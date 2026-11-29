# frozen_string_literal: true

require "version_gem"
require_relative "sponsors/version"

module Kettle
  # Sponsor badges for Ruby and kettle-jem managed projects.
  #
  # Sponsors and settings are read from +.kettle/sponsors.yml+ (one-time
  # migrated from legacy +.structuredmerge/kettle-jem.yml+ entries via
  # {Migrator}). By default each badge is served from the configured central
  # badge server; sponsors marked +badge: local+ are rendered into the project
  # instead.
  module Sponsors
    class Error < StandardError; end

    # Base URL of the central badge host (https://logos.galtzo.com).
    CENTRAL_BASE = "https://logos.galtzo.com/assets/images/sponsors"
    # Default directory (relative to the project root) for locally rendered badges.
    LOCAL_DIR = "docs/assets/images/sponsors"
    # Canonical project configuration path.
    CONFIG_PATH = ".kettle/sponsors.yml"
    # Legacy configuration path migrated once into CONFIG_PATH and pruned.
    LEGACY_CONFIG_PATH = ".structuredmerge/kettle-jem.yml"

    autoload :Theme, "kettle/sponsors/theme"
    autoload :BadgeServer, "kettle/sponsors/badge_server"
    autoload :Sponsor, "kettle/sponsors/sponsor"
    autoload :Config, "kettle/sponsors/config"
    autoload :Migrator, "kettle/sponsors/migrator"
    autoload :Checksum, "kettle/sponsors/checksum"
    autoload :LogoLoader, "kettle/sponsors/logo_loader"
    autoload :FontSubsetter, "kettle/sponsors/font_subsetter"
    autoload :Icons, "kettle/sponsors/icons"
    autoload :Animations, "kettle/sponsors/animations"
    autoload :ShieldRenderer, "kettle/sponsors/shield_renderer"
    autoload :BadgeRenderer, "kettle/sponsors/badge_renderer"
    autoload :Markup, "kettle/sponsors/markup"
    autoload :ReadmeUpdater, "kettle/sponsors/readme_updater"
    autoload :Renderer, "kettle/sponsors/renderer"
    autoload :Registry, "kettle/sponsors/registry"
    autoload :Verifier, "kettle/sponsors/verifier"
    autoload :CLI, "kettle/sponsors/cli"
    autoload :Plugin, "kettle/sponsors/plugin"

    class << self
      # Entry point called by kettle-jem when this gem is listed under +plugins:+.
      def register_kettle_jem_plugin(registrar)
        Plugin.register!(registrar)
      end
    end
  end
end

Kettle::Sponsors::Version.class_eval do
  extend VersionGem::Basic
end
