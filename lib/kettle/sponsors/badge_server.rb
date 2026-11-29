# frozen_string_literal: true

module Kettle
  module Sponsors
    # Configuration for a central badge-server project (such as +galtzo-floss/logos+
    # hosted at +https://logos.galtzo.com+).
    #
    # Captures both the public hosting URL (+url+ + +asset_root+, or an explicit
    # +base_url+) and optional local-clone coordinates (+path+, +dir+, +registry+)
    # for publishing and rendering badges directly into a local checkout.
    class BadgeServer
      DEFAULT_URL = "https://logos.galtzo.com"
      DEFAULT_ASSET_ROOT = "assets/images/sponsors"
      DEFAULT_DIR = LOCAL_DIR
      DEFAULT_REGISTRY = "sponsors.yml"

      attr_reader :url, :asset_root, :path, :dir, :registry

      # Build a BadgeServer from a YAML-loaded Hash and optional ENV overrides.
      #
      # @param hash [Hash, nil] badge-server configuration mapping
      # @param env [Hash] environment variables for fallback overrides
      # @param _options [Hash] forward-compatible options
      # @return [BadgeServer]
      def self.from_h(hash = nil, env: ENV, **_options)
        h = hash.is_a?(Hash) ? hash : {}
        new(
          url: h["url"] || env["KETTLE_SPONSORS_SERVER_URL"],
          asset_root: h["asset_root"] || env["KETTLE_SPONSORS_SERVER_ASSET_ROOT"],
          base_url: h["base_url"] || env["KETTLE_SPONSORS_SERVER_BASE_URL"],
          path: h["path"] || h["clone_path"] || h["local_path"] || env["KETTLE_SPONSORS_SERVER_PATH"],
          dir: h["dir"] || h["output_dir"] || env["KETTLE_SPONSORS_SERVER_DIR"],
          registry: h["registry"] || env["KETTLE_SPONSORS_SERVER_REGISTRY"]
        )
      end

      def initialize(
        url: nil,
        asset_root: nil,
        base_url: nil,
        path: nil,
        dir: nil,
        registry: nil,
        **_options
      )
        @explicit_base_url = normalize_http_url(base_url, field: "base_url")
        @url = normalize_http_url(url, field: "url") || DEFAULT_URL
        @asset_root = normalize_relative(asset_root.nil? ? DEFAULT_ASSET_ROOT : asset_root)
        @path = normalize_optional(path)
        @dir = normalize_relative(dir.nil? ? DEFAULT_DIR : dir)
        @registry = normalize_optional(registry) || DEFAULT_REGISTRY
      end

      # Public base URL where central SVGs are served (without trailing slash).
      #
      # @return [String]
      def base_url
        return @explicit_base_url if @explicit_base_url
        return url if asset_root.empty?

        "#{url}/#{asset_root}"
      end

      # Expanded local clone path of the badge-server repository, or nil when unconfigured.
      #
      # @param base_dir [String, nil] directory for resolving relative +path+
      # @param _options [Hash] forward-compatible options
      # @return [String, nil]
      def clone_path(base_dir: nil, **_options)
        return unless path

        File.expand_path(path, base_dir || Dir.pwd)
      end

      # @param base_dir [String, nil]
      # @param _options [Hash] forward-compatible options
      # @return [Boolean] true when +path+ is configured and exists as a directory
      def local_clone?(base_dir: nil, **_options)
        resolved = clone_path(base_dir: base_dir)
        !resolved.nil? && File.directory?(resolved)
      end

      # Expanded output directory inside the local badge-server clone, or nil if unconfigured.
      #
      # @param base_dir [String, nil]
      # @param _options [Hash] forward-compatible options
      # @return [String, nil]
      def output_dir(base_dir: nil, **_options)
        root = clone_path(base_dir: base_dir)
        return unless root

        dir.empty? ? root : File.expand_path(dir, root)
      end

      # Expanded path to the registry YAML inside the local badge-server clone, or nil if unconfigured.
      #
      # @param base_dir [String, nil]
      # @param _options [Hash] forward-compatible options
      # @return [String, nil]
      def registry_path(base_dir: nil, **_options)
        root = clone_path(base_dir: base_dir)
        return unless root

        File.expand_path(registry, root)
      end

      # Return a copy with selected attributes overridden.
      #
      # @param overrides [Hash] attributes to override
      # @return [BadgeServer]
      def with(**overrides)
        self.class.new(
          url: overrides.fetch(:url, url),
          asset_root: overrides.fetch(:asset_root, asset_root),
          base_url: overrides.fetch(:base_url, @explicit_base_url),
          path: overrides.fetch(:path, path),
          dir: overrides.fetch(:dir, dir),
          registry: overrides.fetch(:registry, registry)
        )
      end

      # @return [Hash{String => Object}]
      def to_h
        {
          "url" => url,
          "asset_root" => asset_root,
          "base_url" => base_url,
          "path" => path,
          "dir" => dir,
          "registry" => registry
        }
      end

      private

      def normalize_http_url(value, field:)
        str = normalize_optional(value)
        return unless str

        trimmed = str.chomp("/")
        raise Error, "badge server #{field} must be an http(s) URL: #{trimmed.inspect}" unless trimmed.match?(%r{\Ahttps?://}i)

        trimmed
      end

      def normalize_relative(value)
        value.to_s.strip.gsub(%r{\A/+|/+\z}, "")
      end

      def normalize_optional(value)
        str = value.to_s.strip
        str.empty? ? nil : str
      end
    end
  end
end
