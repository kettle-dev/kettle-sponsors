# frozen_string_literal: true

require "date"
require "fileutils"
require "psych"
require "yaml"

module Kettle
  module Sponsors
    # Single, deterministic one-time migrator from legacy sponsor configuration
    # (in +.structuredmerge/kettle-jem.yml+ or a legacy YAML file) to canonical
    # +.kettle/sponsors.yml+.
    #
    # Always removes the migrated legacy keys from the source file (preserving
    # comments and unrelated keys via Psych AST line ranges), or deletes the
    # legacy file outright if it contained only migrated sponsor config.
    module Migrator
      HEADER = "# kettle-sponsors configuration. Managed independently of kettle-jem.\n"
      LEGACY_README_KEYS = %w[corporate_sponsors sponsor_theme sponsor_server sponsor_badges].freeze
      LEGACY_TOP_KEYS = %w[corporate_sponsors sponsor_theme sponsor_server badge_server sponsor_badges].freeze

      module_function

      # Migrate legacy sponsor configuration into +.kettle/sponsors.yml+ and
      # prune the migrated keys from the legacy file.
      #
      # @param project_root [String] project directory
      # @param legacy_path [String, nil] override source path (defaults to +LEGACY_CONFIG_PATH+)
      # @param target_path [String, nil] override target path (defaults to +CONFIG_PATH+)
      # @param _options [Hash] forward-compatible options
      # @return [Hash{Symbol => Object}] +{migrated:, target:, source:, deleted_source:}+
      def migrate!(project_root: Dir.pwd, legacy_path: nil, target_path: nil, **_options)
        source = legacy_path ? File.expand_path(legacy_path, project_root) : File.join(project_root, LEGACY_CONFIG_PATH)
        target = target_path ? File.expand_path(target_path, project_root) : File.join(project_root, CONFIG_PATH)
        return {migrated: false, target: target, source: source, deleted_source: false} unless File.file?(source)

        extracted = extract_legacy(Config.read_yaml(source))
        return {migrated: false, target: target, source: source, deleted_source: false} if extracted.empty?

        merged = merge_canonical(Config.read_yaml(target), extracted)
        write_canonical(target, merged)
        deleted_source = prune_legacy_file(source)

        {migrated: true, target: target, source: source, deleted_source: deleted_source}
      end

      def extract_legacy(data)
        return {} unless data.is_a?(Hash) && !data.empty?

        result = {}
        raw_sponsors = data.dig("readme", "corporate_sponsors") ||
          data.dig("sponsorships", "corporate") ||
          data["corporate_sponsors"]
        unless raw_sponsors.nil?
          result["sponsors"] = Array(raw_sponsors).map { |entry| normalize_legacy_sponsor(entry) }
        end

        raw_theme = data.dig("readme", "sponsor_theme") || data["sponsor_theme"]
        result["theme"] = raw_theme.dup if raw_theme.is_a?(Hash) && !raw_theme.empty?

        raw_server = data.dig("readme", "sponsor_server") || data["sponsor_server"] || data["badge_server"]
        if raw_server.is_a?(Hash) && !raw_server.empty?
          result["server"] = normalize_legacy_server(raw_server)
        end

        raw_badges = data.dig("readme", "sponsor_badges") || data["sponsor_badges"]
        result["readme"] = raw_badges.dup if raw_badges.is_a?(Hash) && !raw_badges.empty?

        result
      end

      def normalize_legacy_sponsor(entry)
        raise Error, "legacy sponsor entry must be a mapping" unless entry.is_a?(Hash)

        Sponsor.new(
          name: entry["name"],
          href: entry["target_href"] || entry["url"],
          since: entry["since"],
          until_date: entry["until"],
          description: entry["description"],
          badge: entry["badge"],
          kind: entry["kind"],
          logo: entry["logo"] || entry["image_src"] || entry["img_src"],
          label: entry["label"],
          color: entry["color"],
          logo_background: entry["logo_background"]
        ).to_registry_h
      end

      def normalize_legacy_server(raw)
        {
          "url" => raw["url"],
          "asset_root" => raw["asset_root"],
          "base_url" => raw["base_url"],
          "path" => raw["path"] || raw["clone_path"] || raw["local_path"],
          "dir" => raw["dir"] || raw["output_dir"],
          "registry" => raw["registry"]
        }.reject { |_, value| value.nil? || value.to_s.strip.empty? }
      end

      def merge_canonical(existing, extracted)
        merged = {}

        %w[server theme readme].each do |section|
          ex = existing[section].is_a?(Hash) ? existing[section] : {}
          inc = extracted[section].is_a?(Hash) ? extracted[section] : {}
          combined = inc.merge(ex)
          merged[section] = combined unless combined.empty?
        end

        existing_sponsors = Array(existing["sponsors"]).map { |h| Sponsor.from_h(h) }
        legacy_sponsors = Array(extracted["sponsors"]).map { |h| Sponsor.from_h(h) }
        # Existing canonical entries win over migrated legacy entries.
        combined_sponsors = Registry.merge(legacy_sponsors, existing_sponsors)
        merged["sponsors"] = combined_sponsors.map(&:to_registry_h) if existing.key?("sponsors") || extracted.key?("sponsors")

        merged
      end

      def write_canonical(path, data)
        FileUtils.mkdir_p(File.dirname(path))
        yaml = HEADER + data.to_yaml.sub(/\A---\s*\n/, "")
        File.write(path, yaml)
      end

      def prune_legacy_file(path)
        content = File.read(path)
        pruned = remove_legacy_keys(content)
        parsed = YAML.safe_load(pruned, permitted_classes: [Date], aliases: true)
        if (parsed.nil? || (parsed.is_a?(Hash) && parsed.empty?)) && File.basename(path) != "kettle-jem.yml"
          File.delete(path)
          return true
        end

        File.write(path, pruned)
        false
      end

      def remove_legacy_keys(content)
        doc = Psych.parse(content)
        root = doc&.root
        return content unless root.is_a?(Psych::Nodes::Mapping)

        ranges = collect_legacy_line_ranges(root)
        return content if ranges.empty?

        lines = content.lines
        delete_indices = {}
        ranges.each { |s, e| (s..e).each { |idx| delete_indices[idx] = true } }
        kept = lines.each_with_index.reject { |_, idx| delete_indices[idx] }.map(&:first).join
        kept = "#{kept}\n" if !kept.empty? && !kept.end_with?("\n")
        kept
      end

      def collect_legacy_line_ranges(root)
        ranges = []
        root.children.each_slice(2) do |key_node, val_node|
          next unless key_node.is_a?(Psych::Nodes::Scalar)

          case key_node.value
          when *LEGACY_TOP_KEYS
            ranges << node_line_range(key_node, val_node)
          when "readme"
            collect_nested_ranges(key_node, val_node, LEGACY_README_KEYS, ranges)
          when "sponsorships"
            collect_nested_ranges(key_node, val_node, %w[corporate], ranges)
          end
        end
        ranges
      end

      def collect_nested_ranges(parent_key, parent_val, target_keys, ranges)
        return unless parent_val.is_a?(Psych::Nodes::Mapping)

        pairs = parent_val.children.each_slice(2).to_a
        matched = pairs.select { |k, _| k.is_a?(Psych::Nodes::Scalar) && target_keys.include?(k.value) }
        return if matched.empty?

        if matched.size == pairs.size
          ranges << node_line_range(parent_key, parent_val)
        else
          matched.each { |k, v| ranges << node_line_range(k, v) }
        end
      end

      def node_line_range(key_node, val_node)
        [key_node.start_line, [key_node.end_line, last_content_line(val_node)].max]
      end

      def last_content_line(node)
        if node.respond_to?(:children) && node.children && !node.children.empty?
          return last_content_line(node.children.last)
        end
        return node.end_line - 1 if node.end_column.zero? && node.end_line > node.start_line

        node.end_line
      end
    end
  end
end
