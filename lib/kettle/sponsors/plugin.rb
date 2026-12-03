# frozen_string_literal: true

module Kettle
  module Sponsors
    # kettle-jem plugin: migrates legacy sponsor config once to +.kettle/sponsors.yml+,
    # renders locally-hosted badges, and injects sponsor badge slots into README.md
    # after template files exist.
    # Central badges need no local files; they are referenced by URL.
    module Plugin
      module_function

      def register!(registrar)
        registrar.after_phase(:remaining_files) do |context:, **|
          apply(context)
        end
      end

      def apply(context)
        migrate_legacy(context)
        render_local(context)
        update_readme(context)
      end

      def migrate_legacy(context)
        result = Migrator.migrate!(project_root: context.project_root)
        return unless result[:migrated]

        context.helpers.record_template_result(result[:target], :replace)
        context.helpers.record_template_result(result[:source], result[:deleted_source] ? :delete : :replace)
        context.out.report_detail("[kettle-sponsors] Migrated legacy sponsor config to #{CONFIG_PATH}")
      rescue Error => e
        context.out.warning("[kettle-sponsors] #{e.message}")
      end

      def render_local(context)
        config_path = File.join(context.project_root, CONFIG_PATH)
        loaded = Config.load_all(config_path)
        local = loaded[:sponsors].select(&:local?)
        return if local.empty?

        local_dir = loaded[:readme].fetch(:local_dir, LOCAL_DIR)
        out = File.join(context.project_root, local_dir)
        Renderer.render(local, out: out, theme: loaded[:theme], base_dir: context.project_root).each do |path|
          context.helpers.record_template_result(path, :replace)
        end
        context.out.report_detail("[kettle-sponsors] #{local.size} local sponsor badge(s) up to date")
      rescue Error => e
        context.out.warning("[kettle-sponsors] #{e.message}")
      end

      def update_readme(context)
        readme_path = File.join(context.project_root, "README.md")
        return unless File.file?(readme_path)

        config_path = File.join(context.project_root, CONFIG_PATH)
        loaded = Config.load_all(config_path)
        readme_opts = loaded[:readme]
        local_dir = readme_opts.fetch(:local_dir, LOCAL_DIR)

        changed = ReadmeUpdater.update_file(
          readme_path,
          sponsors: loaded[:sponsors],
          server: loaded[:server],
          local_base: local_dir,
          anchor: readme_opts.fetch(:anchor, ReadmeUpdater::DEFAULT_ANCHOR),
          card_width: readme_opts[:card_width],
          card_height: readme_opts[:card_height],
          attribution: readme_opts.fetch(:attribution, true)
        )
        return unless changed

        context.helpers.record_template_result(readme_path, :replace)
        context.out.report_detail("[kettle-sponsors] Updated README.md sponsor badge slots")
      rescue Error => e
        context.out.warning("[kettle-sponsors] #{e.message}")
      end
    end
  end
end
