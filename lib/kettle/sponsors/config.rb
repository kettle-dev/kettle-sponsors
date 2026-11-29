# frozen_string_literal: true

require "yaml"
require "date"

module Kettle
  module Sponsors
    # Loads sponsors, optional theme, badge-server, and README layout settings
    # from a kettle-jem config file or a standalone registry.
    module Config
      module_function

      # @param path [String] kettle-jem.yml (sponsors under readme.corporate_sponsors)
      #   or a registry file with a top-level +sponsors:+ list.
      # @return [Array<Sponsor>] all sponsors, active or not, in file order
      def load(path)
        data = read_yaml(path)
        return [] if data.empty?

        entries = data["sponsors"] || data.dig("readme", "corporate_sponsors") ||
          data.dig("sponsorships", "corporate") || data["corporate_sponsors"]
        sponsors = Array(entries).map { |entry| Sponsor.from_h(entry) }
        dupes = sponsors.group_by(&:slug).select { |_, list| list.size > 1 }.keys
        raise Error, "sponsor slug collision: #{dupes.join(", ")}" unless dupes.empty?

        sponsors
      end

      # Load theme settings from +readme.sponsor_theme+, +sponsor_theme+, or +theme+.
      #
      # @param path [String] path to config or registry YAML
      # @return [Theme]
      def load_theme(path)
        data = read_yaml(path)
        raw = data.dig("readme", "sponsor_theme") || data["sponsor_theme"] || data["theme"]
        Theme.from_h(raw)
      end

      # Load badge-server settings from +readme.sponsor_server+, +sponsor_server+,
      # or +badge_server+, with ENV fallbacks.
      #
      # @param path [String] path to config or registry YAML
      # @param env [Hash] environment variables for fallback overrides
      # @param _options [Hash] forward-compatible options
      # @return [BadgeServer]
      def load_server(path, env: ENV, **_options)
        data = read_yaml(path)
        raw = data.dig("readme", "sponsor_server") || data["sponsor_server"] || data["badge_server"]
        BadgeServer.from_h(raw, env: env)
      end

      # Load optional README badge-slot layout settings from +readme.sponsor_badges+
      # or +sponsor_badges+.
      #
      # Supported keys: +shields_anchor+, +card_height+, +card_width+, +local_dir+.
      #
      # @param path [String] path to config or registry YAML
      # @return [Hash{Symbol => Object}]
      def load_readme_options(path)
        data = read_yaml(path)
        raw = data.dig("readme", "sponsor_badges") || data["sponsor_badges"]
        return {} unless raw.is_a?(Hash)

        opts = {}
        opts[:anchor] = raw["shields_anchor"] if raw.key?("shields_anchor")
        opts[:card_height] = raw["card_height"] if raw.key?("card_height")
        opts[:card_width] = raw["card_width"] if raw.key?("card_width")
        opts[:local_dir] = raw["local_dir"] if raw.key?("local_dir") && !raw["local_dir"].to_s.strip.empty?
        opts
      end

      # Load sponsors, theme, badge server, and README options from +path+.
      #
      # @param path [String]
      # @param env [Hash] environment variables for server fallbacks
      # @param _options [Hash] forward-compatible options
      # @return [Hash{Symbol => Object}] +{sponsors:, theme:, server:, readme:}+
      def load_all(path, env: ENV, **_options)
        {
          sponsors: load(path),
          theme: load_theme(path),
          server: load_server(path, env: env),
          readme: load_readme_options(path)
        }
      end

      def read_yaml(path)
        return {} unless File.file?(path)

        YAML.safe_load_file(path, permitted_classes: [Date], aliases: true) || {}
      end
    end
  end
end
