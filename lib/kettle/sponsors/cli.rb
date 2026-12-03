# frozen_string_literal: true

require "optparse"

module Kettle
  module Sponsors
    # kettle-sponsors [--config PATH] [--out DIR] [--check | --verify] [--force]
    #                 [--fetch-logos] [--animate MODE] [--shield-style STYLE]
    #                 [--font STACK] [--font-file PATH] [--coin-metal METAL]
    #                 [--server-path PATH] [--server-dir DIR] [--server-url URL]
    #                 [--asset-root PATH] [--base-url URL]
    # kettle-sponsors migrate [--from PATH] [--config PATH]
    # kettle-sponsors publish [--from PATH] [--registry PATH] [--server-path PATH]
    # kettle-sponsors sync [--from PATH] [--server-path PATH] [--server-dir DIR]
    # kettle-sponsors readme [--readme PATH] [--anchor ANCHOR] [--height H] [--width W]
    class CLI
      SUBCOMMANDS = %w[migrate publish sync readme].freeze

      def initialize(argv, out: $stdout, env: ENV, **_options)
        @argv = argv
        @out = out
        @env = env
        @config = CONFIG_PATH
        @dir = nil
        @mode = :render
        @force = false
        @from = nil
        @registry = nil
        @readme_path = "README.md"
        @readme_overrides = {}
        @theme_overrides = {}
        @server_overrides = {}
      end

      # @return [Integer] exit status. With --check: 0 when badges are current, 1 when stale.
      def run
        @mode = @argv.shift.to_sym if SUBCOMMANDS.include?(@argv.first)
        parser.parse!(@argv)
        return migrate if @mode == :migrate

        Migrator.migrate!(project_root: Dir.pwd) if @config == CONFIG_PATH

        loaded = Config.load_all(@config, env: @env)
        sponsors = loaded[:sponsors]
        theme = @theme_overrides.empty? ? loaded[:theme] : loaded[:theme].with(**@theme_overrides)
        server = @server_overrides.empty? ? loaded[:server] : loaded[:server].with(**@server_overrides)
        readme_opts = loaded[:readme].merge(@readme_overrides)

        case @mode
        when :publish then publish(server)
        when :sync then sync(server, theme)
        when :readme then update_readme(sponsors, server, readme_opts)
        when :check then check(sponsors, theme, resolve_out_dir(readme_opts))
        when :verify then verify(sponsors, server)
        else render(sponsors, theme, resolve_out_dir(readme_opts))
        end
      rescue Error, OptionParser::ParseError => e
        warn("kettle-sponsors: #{e.message}")
        2
      end

      private

      def migrate
        result = Migrator.migrate!(project_root: Dir.pwd, legacy_path: @from, target_path: @config)
        @out.puts(result[:migrated] ? "migrated legacy sponsor config to #{result[:target]}" : "no legacy sponsor config to migrate")
        0
      end

      def publish(server)
        source = @from || @config
        registry = resolve_registry_path(server)
        raise Error, "publish requires --from and --registry (or configured server.path)" unless source && registry

        changed = Registry.publish(from: File.expand_path(source), registry: File.expand_path(registry))
        @out.puts(changed ? "registry updated: #{registry}" : "registry unchanged")
        0
      end

      def sync(server, theme)
        source = @from || @config
        base_dir = Config.project_root_for(source)
        registry = resolve_registry_path(server, base_dir: base_dir)
        out_dir = server.output_dir(base_dir: base_dir)
        raise Error, "sync requires server.path (or --server-path)" unless registry && out_dir

        changed = Registry.publish(from: File.expand_path(source), registry: File.expand_path(registry))
        registry_sponsors = Config.load(registry)
        written = Renderer.render(
          registry_sponsors,
          out: out_dir,
          force: @force,
          theme: theme,
          base_dir: server.clone_path(base_dir: base_dir)
        )
        @out.puts(changed ? "registry updated: #{registry}" : "registry unchanged")
        @out.puts(written.empty? ? "sponsor badges up to date" : "rendered #{written.size} file(s) into #{out_dir}")
        0
      end

      def update_readme(sponsors, server, readme_opts)
        local_dir = readme_opts.fetch(:local_dir, LOCAL_DIR)
        changed = ReadmeUpdater.update_file(
          @readme_path,
          sponsors: sponsors,
          server: server,
          local_base: local_dir,
          anchor: readme_opts.fetch(:anchor, ReadmeUpdater::DEFAULT_ANCHOR),
          card_width: readme_opts[:card_width],
          card_height: readme_opts[:card_height],
          attribution: readme_opts.fetch(:attribution, true)
        )
        @out.puts(changed ? "README updated: #{@readme_path}" : "README unchanged")
        0
      end

      def check(sponsors, theme, out_dir)
        stale = Renderer.stale?(sponsors, out: out_dir, theme: theme)
        @out.puts(stale ? "sponsors changed" : "sponsors unchanged")
        stale ? 1 : 0
      end

      def verify(sponsors, server)
        results = Verifier.verify(sponsors, base: server.base_url)
        results.each { |url, ok| @out.puts("#{ok ? "ok     " : "MISSING"} #{url}") }
        results.value?(false) ? 1 : 0
      end

      def render(sponsors, theme, out_dir)
        base_dir = Config.project_root_for(@config)
        written = Renderer.render(sponsors, out: out_dir, force: @force, theme: theme, base_dir: base_dir)
        @out.puts(written.empty? ? "sponsor badges up to date" : "rendered #{written.size} file(s)")
        0
      end

      def resolve_out_dir(readme_opts)
        return @dir if @dir

        local_dir = readme_opts.fetch(:local_dir, LOCAL_DIR)
        return local_dir if local_dir.start_with?("/")

        File.expand_path(local_dir, Config.project_root_for(@config))
      end

      def resolve_registry_path(server, base_dir: nil)
        return @registry if @registry

        root = base_dir || Config.project_root_for(@from || @config)
        server.registry_path(base_dir: root)
      end

      def parser
        OptionParser.new do |o|
          o.banner = "Usage: kettle-sponsors [migrate|publish|sync|readme] [options]"
          o.on("--config PATH", "sponsors config or registry (default #{CONFIG_PATH})") { |v| @config = v }
          o.on("--out DIR", "output directory (default #{LOCAL_DIR})") { |v| @dir = v }
          o.on("--check", "exit 1 if badges are stale, 0 if current") { @mode = :check }
          o.on("--verify", "HEAD-check central badge URLs (network)") { @mode = :verify }
          o.on("--from PATH", "migrate/publish/sync: source config with sponsors") { |v| @from = v }
          o.on("--registry PATH", "publish/sync: registry file to merge into") { |v| @registry = v }
          o.on("--force", "render even when unchanged") { @force = true }
          o.on("--fetch-logos", "fetch remote http(s) logo URLs and embed them") { @theme_overrides[:fetch_logos] = true }
          o.on("--animate MODE", "animation mode: #{Theme::ANIMATE_MODES.join(", ")}") { |v| @theme_overrides[:animate] = v }
          o.on("--shield-style STYLE", "small badge style: #{Theme::SHIELD_STYLES.join(", ")}") { |v| @theme_overrides[:shield_style] = v }
          o.on("--font STACK", "CSS font-family stack") { |v| @theme_overrides[:font] = v }
          o.on("--font-file PATH", "font file to subset via pyftsubset and embed") { |v| @theme_overrides[:font_file] = v }
          o.on("--coin-metal METAL", "financial coin style: #{Theme::COIN_METALS.join(", ")}") { |v| @theme_overrides[:coin_metal] = v }
          o.on("--server-path PATH", "local clone path of badge-server repo (e.g. ../logos)") { |v| @server_overrides[:path] = v }
          o.on("--server-dir DIR", "output directory inside badge-server repo") { |v| @server_overrides[:dir] = v }
          o.on("--server-url URL", "public origin URL of badge-server site") { |v| @server_overrides[:url] = v }
          o.on("--asset-root PATH", "URL path prefix where badge-server exposes assets") { |v| @server_overrides[:asset_root] = v }
          o.on("--base-url URL", "explicit public base URL override for central badges") { |v| @server_overrides[:base_url] = v }
          o.on("--readme PATH", "readme: path to README file (default README.md)") { |v| @readme_path = v }
          o.on("--anchor ANCHOR", "readme: shared anchor for shields group ('none' for per-sponsor links)") do |v|
            @readme_overrides[:anchor] = (v.strip.empty? || v.strip.downcase == "none") ? false : v
          end
          o.on("--height HEIGHT", "readme: uniform HTML height attribute for card badges") { |v| @readme_overrides[:card_height] = v }
          o.on("--width WIDTH", "readme: HTML width attribute for card badges") { |v| @readme_overrides[:card_width] = v }
          o.on("--[no-]attribution", "readme: append kettle-sponsors attribution blurb after cards (default true)") { |v| @readme_overrides[:attribution] = v }
        end
      end
    end
  end
end
