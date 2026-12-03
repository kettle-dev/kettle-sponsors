# frozen_string_literal: true

require "yaml"
require "date"

module Kettle
  module Sponsors
    # Loads sponsors, theme, badge-server, and README layout settings from the
    # canonical +.kettle/sponsors.yml+ (or a standalone registry YAML).
    #
    # Legacy +.structuredmerge/kettle-jem.yml+ sponsor keys are never read here;
    # run {Migrator.migrate!} first so legacy config is migrated once and removed.
    module Config
      module_function

      # @param path [String] path to +.kettle/sponsors.yml+ or a registry file
      # @return [Array<Sponsor>] all sponsors, active or not, in file order
      def load(path)
        data = read_yaml(path)
        return [] if data.empty?

        sponsors = Array(data["sponsors"]).map { |entry| Sponsor.from_h(entry) }
        dupes = sponsors.group_by(&:slug).select { |_, list| list.size > 1 }.keys
        raise Error, "sponsor slug collision: #{dupes.join(", ")}" unless dupes.empty?

        sponsors
      end

      # Load theme settings from top-level +theme:+.
      #
      # @param path [String] path to +.kettle/sponsors.yml+ or registry YAML
      # @return [Theme]
      def load_theme(path)
        data = read_yaml(path)
        Theme.from_h(data["theme"])
      end

      # Load badge-server settings from top-level +server:+, with ENV fallbacks.
      #
      # @param path [String] path to +.kettle/sponsors.yml+ or registry YAML
      # @param env [Hash] environment variables for fallback overrides
      # @param _options [Hash] forward-compatible options
      # @return [BadgeServer]
      def load_server(path, env: ENV, **_options)
        data = read_yaml(path)
        BadgeServer.from_h(data["server"], env: env)
      end

      # Load optional README badge-slot layout settings from top-level +readme:+.
      #
      # Supported keys: +shields_anchor+, +card_height+, +card_width+, +local_dir+, +attribution+.
      #
      # @param path [String] path to +.kettle/sponsors.yml+
      # @return [Hash{Symbol => Object}]
      def load_readme_options(path)
        data = read_yaml(path)
        raw = data["readme"]
        return {} unless raw.is_a?(Hash)

        opts = {}
        opts[:anchor] = raw["shields_anchor"] if raw.key?("shields_anchor")
        opts[:card_height] = raw["card_height"] if raw.key?("card_height")
        opts[:card_width] = raw["card_width"] if raw.key?("card_width")
        opts[:local_dir] = raw["local_dir"] if raw.key?("local_dir") && !raw["local_dir"].to_s.strip.empty?
        opts[:attribution] = raw["attribution"] if raw.key?("attribution")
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

      # Resolve the project root for a config file path. When +path+ lives inside
      # a +.kettle/+ directory, returns its parent directory; otherwise returns
      # +File.dirname(path)+.
      #
      # @param path [String]
      # @return [String]
      def project_root_for(path)
        dir = File.dirname(File.expand_path(path))
        (File.basename(dir) == ".kettle") ? File.dirname(dir) : dir
      end

      def read_yaml(path)
        return {} unless File.file?(path)

        YAML.safe_load_file(path, permitted_classes: [Date], aliases: true) || {}
      end
    end
  end
end
