# Changelog

[![SemVer 2.0.0][📌semver-img]][📌semver] [![Keep-A-Changelog 1.0.0][📗keep-changelog-img]][📗keep-changelog]

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog][📗keep-changelog],
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html),
and [yes][📌major-versions-not-sacred], platform and engine support are part of the [public API][📌semver-breaking].
Please file a bug if you notice a violation of semantic versioning.

[📌semver]: https://semver.org/spec/v2.0.0.html
[📌semver-img]: https://img.shields.io/badge/semver-2.0.0-FFDD67.svg?style=flat
[📌semver-breaking]: https://github.com/semver/semver/issues/716#issuecomment-869336139
[📌major-versions-not-sacred]: https://tom.preston-werner.com/2022/05/23/major-version-numbers-are-not-sacred.html
[📗keep-changelog]: https://keepachangelog.com/en/1.0.0/
[📗keep-changelog-img]: https://img.shields.io/badge/keep--a--changelog-1.0.0-FFDD67.svg?style=flat

## [Unreleased]

### Added

### Changed

### Deprecated

### Removed

### Fixed

### Security

## [2.0.8] - 2026-12-24

- TAG: [v2.0.8][2.0.8t]
- COVERAGE: 96.62% -- 1171/1212 lines in 21 files
- BRANCH COVERAGE: 80.81% -- 417/516 branches in 21 files
- 56.19% documented

### Added

- kettle-jem-template-20261214-001 - Templating now adds new template defaults to `patterns` and `license_eye.dependency_licenses` in `.structuredmerge/kettle-jem.yml`, keeps project-added items, and drops only items the template itself removed (tracked under `config_defaults` in `.structuredmerge/kettle-jem.lock`). Empty `.github/FUNDING.yml` platform values (`open_collective`, `ko_fi`, `liberapay`, `buy_me_a_coffee`) are filled from configured funding values; existing values are never overwritten.

### Changed

- [kc] kettle-jem/template: updated 15 project files since the last release:
  - configuration (1)
  - dependencies (11)
  - other (2)
  - workflows (1)

- kettle-jem-template-20261215-001 - Default CI platforms to Linux for projects without a platform selection; macOS and Windows can be enabled in kettle-jem configuration.
- kettle-jem-template-20261216-002 - Duel performance regression guards are now enabled by default for `full`-profile gems (opt out with `workflows.duel: false`), seeding a starter `duel/boot_duel.rb` (`duel_process` using `code:` for Duel 0.4.0+) when no `duel/**/*_duel.rb` benchmarks exist yet; existing projects with custom `duel_process` benchmarks should rename `ruby:` to `code:` for Duel 0.4.0.

### Fixed

- kettle-jem-template-20261216-001 - `README.md` templating removes a stale duplicate `## 🦷 FLOSS Funding` section (with its dangling `OPENCOLLECTIVE-ORGANIZATIONS:END` marker and duplicate `[kettle-readme-backers]` reference) left by kettle-jem 8.0.0, and separates headings glued to a closing HTML tag so they are recognized.
- kettle-jem-template-20261217-001 - Copyright notices (`LICENSE.md` and related files) collapse author name aliases from kettle-jem's packaged defaults even when this project's `.structuredmerge/kettle-jem.yml` predates them, removing duplicate holder lines for the same person.
- kettle-jem-template-20261222-001 - `.gitignore` now ignores `Gemfile.local.lock` unanchored at any depth so local-path Bundler lockfiles in standalone gems and monorepo subgems are not accidentally committed.
- kettle-jem-template-20261223-001 - Ignore Combustion internal application test logs.

## [2.0.7] - 2026-12-15

- TAG: [v2.0.7][2.0.7t]
- COVERAGE: 96.62% -- 1171/1212 lines in 21 files
- BRANCH COVERAGE: 80.81% -- 417/516 branches in 21 files
- 56.19% documented

### Changed

- [kc] kettle-jem/template: updated 10 project files since the last release:
  - dependencies (5)
  - documentation (2)
  - other (3)

### Fixed

- kettle-jem-template-20261213-001 - `.gitignore` no longer ignores the main `Gemfile.lock`: templating removes legacy `Gemfile.lock`, `/Gemfile.lock`, and `**/Gemfile.lock` rules, because the lockfile must be committed.

- kettle-jem-template-20261213-002 - Direct-sibling Gemfile wiring now covers sibling gems checked out in a directory with a different name (for example the `ruby-openid` gem in `ruby-openid2/`), passing nomono a `subdirs:` map, so the family `*_DEV` variable resolves them locally.

## [2.0.6] - 2026-12-13

- TAG: [v2.0.6][2.0.6t]
- COVERAGE: 96.62% -- 1171/1212 lines in 21 files
- BRANCH COVERAGE: 80.81% -- 417/516 branches in 21 files
- 56.19% documented

### Changed

- [kc] kettle-jem/template: updated 14 project files since the last release:
  - dependencies (8)
  - documentation (2)
  - other (4)

- kettle-jem-template-20261212-003 - Update the generated Discord notifier workflow to pin sarisia/actions-status-discord v1.17.0.

### Fixed

- kettle-jem-template-20261212-004 - Refresh the appraisal-root lockfile after templating changes direct sibling wiring so release tooling can find the locked nomono bootstrap gem.

- kettle-jem-template-20261212-005 - Generated `Appraisal.root.gemfile` now declares `gem "nomono"` outside the env-gated direct-sibling block (guarded by `!respond_to?(:generator_only)` and skipped below Ruby 3.2, nomono's own floor), so Bundler keeps nomono registry-locked in `Appraisal.root.gemfile.lock` across rewrites in every env while old-Ruby compatibility lanes can still bundle; previously the first plain-env `bundle` run dropped it and release bootstrap isolation failed with `Cannot isolate Gemfile bootstrap "nomono"`.

- kettle-jem-template-20261212-006 - Generated `Appraisal.root.gemfile` loads `gemfiles/modular/templating.gemfile` under plain Bundler (`bundle check`/`install`/`update`) when `K_JEM_TEMPLATING=true` or `STRUCTUREDMERGE_DEV` is set, not only inside `generator_only`, so unreleased StructuredMerge siblings resolve outside Appraisal generation.

## [2.0.5] - 2026-12-12

- TAG: [v2.0.5][2.0.5t]
- COVERAGE: 96.62% -- 1171/1212 lines in 21 files
- BRANCH COVERAGE: 80.81% -- 417/516 branches in 21 files
- 56.19% documented

### Added

- kettle-jem-template-20261206-002 - New optional `templates.include` / `templates.exclude` config keys layer durable per-project deviations over the template profile's default entries; both are re-applied on every templating run. Typical use: monorepos that lint at the root can exclude member RuboCop configs (`exclude: [.rubocop, .rubocop.yml, .rubocop_rspec.yml]`) without the profile sync restoring them.

### Changed

- [kc] kettle-jem/template: updated 34 project files since the last release:
  - dependencies (26)
  - documentation (2)
  - other (3)
  - workflows (3)

- kettle-jem-template-20261206-001 - The modular templating Gemfile now admits `tree_sitter_language_pack` 2.x
  (default requirements `"< 3", ">= 1.16.2"`, was `"~> 1.16", ">= 1.16.2"`), so bundles resolve the TSLP 2.0 alef-generated native binding; TSLP 2.0 requires Ruby >= 3.3, so older Rubies keep resolving 1.x.
- kettle-jem-template-20261207-001 - Documented the changelog and release policy in `AGENTS.md`: user-facing changes require an `## [Unreleased]` entry in `CHANGELOG.md` in the same PR (added via `bundle exec kettle-changelog --add-unreleased-entry`, the only approved method), purely internal changes need no entry, and no release should be proposed or cut when `## [Unreleased]` is empty.
- kettle-jem-template-20261210-003 - Gated `.github/workflows/platforms.yml` pull requests (macOS and Windows) on branch names (`platforms/*`, `macos/*`, `windows/*`, `feature/release*`) or `Release ` PR titles — matching JRuby and TruffleRuby workflows — and documented the branch conventions in `CONTRIBUTING.md`.

### Fixed

- kettle-jem-template-20261207-002 - Direct-sibling dependency blocks in generated `Gemfile`s indent the nomono bootstrap consistently with the enclosing `if` block; previously only its first line inherited indentation and the rest rendered flush-left, producing `Layout/IndentationConsistency` and `Layout/CommentIndentation` findings.

- kettle-jem-template-20261207-003 - Generated `gemfiles/modular/templating.gemfile` aligns the TSLP requirement branch with the project layout style (indented bodies, aligned `else`/`end`, no space inside hash braces).

- kettle-jem-template-20261207-004 - Generated `gemfiles/modular/style_local.gemfile` no longer ends its `local_gem_requirements` hash with a trailing comma (`Style/TrailingCommaInHashLiteral`).

- kettle-jem-template-20261207-005 - Generated `.simplecov` uses `SimpleCov::Configuration.method_defined?(:cover)`, satisfying RuboCop's `Style/ModuleMemberExistenceCheck`.

- kettle-jem-template-20261209-001 - Materialized every Ruby-series bucket and transitive modular gemfile referenced by static modular loaders (`gemfiles/modular/x_std_libs.gemfile`, `gemfiles/modular/rspec.gemfile`, `gemfiles/modular/runtime_heads.gemfile`, etc.), preventing Dependabot `dependency_file_not_found` errors on static `eval_gemfile` scans.

- kettle-jem-template-20261210-001 - Updated `.github/workflows/perf.yml` to pass HEAD's exact version-file Ruby (`steps.baseline.outputs.head_ruby`) to `setup-ruby-flash`, preventing Duel `c.ruby = :version_file` mismatches from floating minor caches or `mise.toml` task lines.

- kettle-jem-template-20261210-002 - Generated env-switched direct-sibling `eval_nomono_gems` wiring into `Appraisal.root.gemfile` (guarded by `!respond_to?(:generator_only)` so Appraisal2 skips it), allowing Bundler updates on `Appraisal.root.gemfile` to resolve unreleased sibling gems when `<FAMILY>_DEV` is set.

- kettle-jem-template-20261212-001 - License links in generated `LICENSE.md` and `README.md` percent-encode spaces in license file names (e.g. `Apache%20Software%20License%202.0.md`); raw spaces made the link target an invalid URI and crashed `rake yard` via `yard-relative_markdown_links`.

- kettle-jem-template-20261212-002 - The generated gemspec packages the RBS signature at `sig/<entrypoint_require>.rbs`, the path kettle-jem writes it to; gems whose name differs from their entrypoint (e.g. `ruby-openid` -> `openid`) no longer silently drop the signature from the package.

## [2.0.4] - 2026-12-06

- TAG: [v2.0.4][2.0.4t]
- COVERAGE: 96.62% -- 1171/1212 lines in 21 files
- BRANCH COVERAGE: 80.81% -- 417/516 branches in 21 files
- 56.19% documented

### Changed

- [kc] kettle-jem/template: updated 20 project files since the last release:
  - dependencies (10)
  - other (3)
  - workflows (7)

- kettle-jem-template-20261204-002 - Gated the `AGENTS.md` `autoload` loading
  guidance on Ruby `>= 3.2` (and single-threaded CLIs), recommending eager `require_relative` (`require` on `< 1.9.2`) for multi-threaded `< 3.2` or TruffleRuby libraries.

## [2.0.3] - 2026-12-04

- TAG: [v2.0.3][2.0.3t]
- COVERAGE: 96.62% -- 1171/1212 lines in 21 files
- BRANCH COVERAGE: 80.81% -- 417/516 branches in 21 files
- 56.19% documented

### Changed

- [kc] kettle-jem/template: updated 12 project files since the last release:
  - dependencies (9)
  - other (3)

- kettle-jem-template-20261204-001 - Documented the `autoload` library-loading
  convention and the `kettle-jem`-managed `version.rb` `require_relative` exception in `AGENTS.md`.

## [2.0.2] - 2026-12-04

- TAG: [v2.0.2][2.0.2t]
- COVERAGE: 96.62% -- 1171/1212 lines in 21 files
- BRANCH COVERAGE: 80.81% -- 417/516 branches in 21 files
- 56.19% documented

### Changed

- Widen `ast-crispr` and `ast-crispr-markdown-markly` runtime dependencies from `~> 7.1, >= 7.1.22` to `>= 7.1.22, < 9` to support StructuredMerge 8.x alongside 7.1.x.

## [2.0.1] - 2026-12-04

- TAG: [v2.0.1][2.0.1t]
- COVERAGE: 96.62% -- 1171/1212 lines in 21 files
- BRANCH COVERAGE: 80.81% -- 417/516 branches in 21 files
- 56.19% documented

### Changed

- [kc] kettle-jem/template: updated 34 project files since the last release:
  - code and tests (1)
  - dependencies (17)
  - documentation (2)
  - other (6)
  - workflows (8)
- kettle-jem-template-20261203-007 - Split non-Linux CI lanes (macOS and
  Windows) out of `.github/workflows/current.yml` into `.github/workflows/platforms.yml`
  (with `fail-fast: false`) so macOS runner starvation does not turn the Current MRI badge red.

### Added

- kettle-jem-template-20261025-001 - Duel performance regression guards: the
  Perf workflow compares each pull request, each push to main, and, on a
  schedule, the last release, and `rake duel` compares local changes, with
  the benchmarks in `duel/`.

### Fixed

- kettle-jem-template-20260720-004 - MRI-only projects now omit JRuby and
  TruffleRuby workflow jobs.

## [2.0.0] - 2026-12-03

- TAG: [v2.0.0][2.0.0t]
- COVERAGE: 96.62% -- 1171/1212 lines in 21 files
- BRANCH COVERAGE: 80.81% -- 417/516 branches in 21 files
- 56.19% documented

### Added

- Animation speed control: new `speed:` theme option (`Kettle::Sponsors::Theme#speed`) — a multiplier dividing every animation duration/delay (default 1.0; 2.0 is twice as fast, 0.5 half as fast). The previous hardcoded pacing was slowed 50% when the option was introduced, so `speed: 2.0` restores the original pacing. Documented in the Theme Options table.

- `ReadmeUpdater` now appends a `Create sponsorship badges for your project with kettle-sponsors` attribution blurb after non-empty card badges inside the `kettle-sponsors:cards` slot by default. Disable it per project with `readme.attribution: false` in `.kettle/sponsors.yml` or `--no-attribution` on the CLI; omitted automatically when there are no active sponsors.

### Changed

- [kc] kettle-jem/prepare: updated 12 project files since the last release:
  - configuration (1)
  - dependencies (9)
  - other (2)

- [kc] kettle-jem/template: updated 16 project files since the last release:
  - dependencies (4)
  - documentation (1)
  - other (3)
  - workflows (8)

- BREAKING: Ruby floor raised from >= 3.2 to >= 4.0, and AST-based README slot injection is now non-optional: ast-crispr and ast-crispr-markdown-markly (>= 7.1.22) are declared runtime dependencies, so badge slot injection always uses the StructuredMerge AST stack. The marker-based string fallback is removed. Requires a major version bump at release.

- Framing: the gem is presented as working in any project (any markdown file with the marker slots plus a sponsors config), not only kettle-jem/kettle-family managed projects — summary, description, and synopsis updated; the kettle-jem plugin remains an optional integration.

- Phone badges: the top-right kind icon pill is now 2x as large (32x32, icon at 1.66 scale) for legibility, and auto-width cards reserve the wider pill.

- README examples regenerated with current animations (50% slower defaults) and the 2x phone corner pill, and the fake sponsor entries now match their kinds (financial: recurring donation; services: security audits and dependency scanning) instead of mismatched descriptions.

- [kc] kettle-jem/prepare: updated 9 project files since the last release:
  - dependencies (8)
  - documentation (1)

- kettle-jem-template-20261203-002 - Updated `CODE_OF_CONDUCT.md` and README
  badges from Contributor Covenant 2.1 to Contributor Covenant 3.0.
- kettle-jem-template-20261203-004 - Development Gemfiles now pass
  `relative_paths: true` to `nomono` (`>= 1.1.20`) so sibling `Gemfile.lock`
  PATH remotes stay relative and checkout-independent.
- kettle-jem-template-20261203-006 - Trimmed generated `AGENTS.md` to ~4k
  characters by removing duplicate sections, a hardcoded local path, and
  IDE-specific tool names.

- [kc] kettle-jem/template: updated 9 project files since the last release:
  - dependencies (2)
  - documentation (3)
  - other (4)

### Removed

- kettle-jem-template-20261203-005 - Removed retired Tidelift funding links
  and badges; `SECURITY.md` now directs vulnerability reports to GitHub Private
  Vulnerability Reporting.

## [1.0.0] - 2026-11-29

- TAG: [v1.0.0][1.0.0t]
- COVERAGE: 97.02% -- 1171/1207 lines in 21 files
- BRANCH COVERAGE: 80.86% -- 414/512 branches in 21 files
- 56.25% documented

### Added

- Canonical `.kettle/sponsors.yml` configuration file with one-time `Kettle::Sponsors::Migrator` (and `kettle-sponsors migrate` CLI subcommand) that moves and prunes legacy `.structuredmerge/kettle-jem.yml` sponsor keys while preserving comments (#6).
- AST-addressable README slot injection (`Kettle::Sponsors::ReadmeUpdater` and `kettle-sponsors readme`) populating `<!-- kettle-sponsors:shields:start/end -->` and `<!-- kettle-sponsors:cards:start/end -->` via `Ast::Crispr::Replace` on `html_comment_block` (with marker fallback) (#6).
- Central badge-server configuration (`Kettle::Sponsors::BadgeServer`, `server:` block, `KETTLE_SPONSORS_SERVER_*` ENV overrides) and `kettle-sponsors sync` subcommand (#6).
- Partial date support (`YYYY-MM` and `YYYY`) in `Sponsor#parse_date` (start-of-period for `since`, end-of-period for `until`) (#7).
- Aspect-ratio-aware logo tiles (`LogoLoader.dimensions` / `aspect_ratio` for PNG, JPEG, WebP, and SVG) so wide wordmarks render legibly across desktop, phone, and shield variants (#7).
- Optional `Theme` fixed grid dimensions (`card_width`, `card_height`, `phone_width`) with clean 2-line description wrapping (#7).

### Changed

- Default animation mode changed to `always` (honoring `prefers-reduced-motion: reduce`), `Markup.badges` omits `width=` by default and supports `height:`/`width:` options, and `Verifier` checks `shield/<slug>.svg` URLs (#6).
- `kettle-sponsors` and `--check` default `--out` to `readme.local_dir` from `.kettle/sponsors.yml` when `--out` is omitted (#7).

### Fixed

- Anchored `Markup.shields` now wraps each shield individually in `<a href="#anchor">` separated by spaces outside the link so browsers do not render underlined spaces between badges (#7).

## [0.1.1] - 2026-11-27

- TAG: [v0.1.1][0.1.1t]
- COVERAGE: 96.37% -- 717/744 lines in 18 files
- BRANCH COVERAGE: 80.32% -- 200/249 branches in 18 files
- 59.62% documented

### Added

- Embedded sponsor logo support (`logo` / `image_src` / `img_src`) via `Kettle::Sponsors::LogoLoader`: offline local file & `data:` URI base64 embedding by default, with opt-in cached remote HTTP(S) fetching (`fetch_logos: true` / `--fetch-logos`).
- Sponsorship `kind` support (`financial` default, `compute`, `time`, `services`) with crisp inline SVG vector icons (`Kettle::Sponsors::Icons`) and hybrid desktop (icon + label) / phone (top-right icon pill) layouts.
- Configurable badge theme (`Kettle::Sponsors::Theme`, `readme.sponsor_theme`): `background`, `border`, `text`, `muted`, `description`, `logo_background`, per-kind `accents`, `coin_metal` (`gold` / `silver`), `label_color`, `color`, CSS `font` stack (defaulting to `pboling/pboling`'s stack), and optional `font_file` character subsetting via `pyftsubset` (`Kettle::Sponsors::FontSubsetter`).
- Compact single-line Shields.io-style offline SVG badges (`Kettle::Sponsors::ShieldRenderer`, `Markup.shield` / `Markup.shields`, `<out>/shield/<slug>.svg`) supporting all five canonical styles (`flat`, `flat-square`, `plastic`, `for-the-badge`, `social`).
- Kind-specific CSS animations (`Kettle::Sponsors::Animations`, `animate: none | hover | always`, honoring `prefers-reduced-motion`): 3D metallic gold/silver coins (`financial`), ECG heartbeat sparkline (`compute`), glowing keyboard (`time`), and interlocking gears (`services`).

### Changed

- [kc] kettle-jem/prepare: updated 13 project files since the last release:
  - dependencies (13)

- [kc] kettle-jem/template: updated 10 project files since the last release:
  - dependencies (2)
  - documentation (1)
  - other (4)
  - workflows (3)

### Fixed

- Completed the user-managed `README.md` sections (`Synopsis`, `Configuration`, and `Basic Usage`) documenting `kettle-jem` plugin setup, sponsor configuration options, CLI usage, the Ruby API, and generated SVG badge examples hosted in `docs/images/`.

## [0.1.0] - 2026-11-26

- TAG: [v0.1.0][0.1.0t]
- COVERAGE: 96.84% -- 245/253 lines in 12 files
- BRANCH COVERAGE: 78.87% -- 56/71 branches in 12 files
- 68.42% documented
- Initial release

### Added

- kettle-jem-template-20260720-005 - README Support & Community links now
  include RubyForum.
- kettle-jem-template-20260726-001 - Projects now include YARD lint
  configuration and documentation dependencies so documentation issues fail
  before generated docs are refreshed.
- kettle-jem-template-20260727-001 - Spec harness documentation now lists the
  RSpec helpers provided by `kettle-test`.
- kettle-jem-template-20260913-001 - Templating now also surfaces a review
  entry in `dependency_conflicts.resolve` when a direct development
  dependency doesn't support one or more of this project's declared
  `engines:` and has no template-managed modular home (e.g. `sqlite3` on
  `jruby`). Review each entry and pick a resolution per the project's own
  engine support needs.

- Sponsor badge library: config loader, checksum-gated deterministic SVG renderer (desktop and phone), linked <picture> markup, central logos.galtzo.com URLs with local fallback, opt-in `--verify`, `kettle-sponsors` CLI, and a kettle-jem plugin

- `kettle-sponsors publish --from PATH --registry PATH` merges sponsors by slug into a central registry file (deterministic, idempotent)

### Changed

- [kc] kettle-jem/prepare: updated 6 project files:
  - configuration (1)
  - dependencies (5)

- kettle-jem-template-20260716-002 - Gemspecs now ship fewer repository-only
  files, reducing package noise for downstream packagers.
- kettle-jem-template-20260720-002 - Development Gemfiles now use the released
  `tree_sitter_language_pack` gem 1.13.3 or newer by default.
- kettle-jem-template-20260725-002 - Version specs now use `anonymous_loader` to
  cover `version.rb` without redefining constants, or are removed when version
  specs are not managed for the project.
- kettle-jem-template-20260801-001 - Generated README gem dashboard links now
  use ClickGems instead of BestGems.

- kettle-jem-template-20260728-001 - Generated Ruby workflows now use clearer
  setup-ruby-flash planning and can prepare appraisal-only jobs without
  installing the main Gemfile bundle.

- [kc] kettle-jem/template: updated 131 project files:
  - code and tests (7)
  - configuration (4)
  - dependencies (49)
  - documentation (4)
  - other (43)
  - workflows (24)

### Fixed

- kettle-jem-template-20260720-003 - StructuredMerge Git diff driver config now
  uses the installed `smorg-rb` driver command.
- kettle-jem-template-20260725-001 - Release pull request branches beginning
  with `feature/release` now run JRuby and TruffleRuby workflows.
- kettle-jem-template-20260726-002 - Generated version files now document their
  version namespace and constants, reducing warning-only YARD lint output.
- kettle-jem-template-20260726-003 - Coverage upload steps now treat Coveralls,
  QLTY, and Codecov as optional, so provider outages do not fail CI when local
  coverage thresholds still pass.
- kettle-jem-template-20260728-002 - Generated RuboCop configs now ignore the
  same `gemfiles/vendor/bundle` tree as `.gitignore`, so vendored dependency
  installs are not reported as project lint debt.
- kettle-jem-template-20260728-005 - VersionGem bootstrap now creates the
  missing canonical version spec when a project only has shim namespace version
  specs.
- kettle-jem-template-20260730-001 - Gemspec package file enumeration now runs
  relative to the gemspec directory, so release package contents stay correct
  even when the gemspec is loaded from another working directory.
- kettle-jem-template-20260801-002 - Generated RSpec helpers now normalize
  managed configuration block bindings structurally, preventing mixed block
  parameter names from producing invalid configuration after a merge.
- kettle-jem-template-20260801-003 - Generated project metadata and
  documentation now normalize configured underscore hostnames to valid
  hyphenated hostnames.
- kettle-jem-template-20260801-004 - Generated organization README logos now
  use GitHub's stable organization avatar endpoint instead of assuming a
  matching Galtzo-hosted asset exists.
- kettle-jem-template-20260802-001 - Devcontainer JSON files now merge as JSONC,
  preserving comments and trailing commas during template updates.

- kettle-jem-template-20260728-003 - Generated dep-heads workflows now run
  TruffleRuby jobs with current RubyGems and Bundler, avoiding setup failures
  before the test suite starts.
- kettle-jem-template-20260728-004 - Generated dep-heads workflows now use the
  setup-ruby Bundler install path for direct appraisal Gemfiles, avoiding rv
  lockfile parser failures on Git and path dependencies.

[Unreleased]: https://github.com/kettle-dev/kettle-sponsors/compare/v2.0.8...HEAD
[2.0.8]: https://github.com/kettle-dev/kettle-sponsors/compare/v2.0.7...v2.0.8
[2.0.8t]: https://github.com/kettle-dev/kettle-sponsors/releases/tag/v2.0.8
[2.0.7]: https://github.com/kettle-dev/kettle-sponsors/compare/v2.0.6...v2.0.7
[2.0.7t]: https://github.com/kettle-dev/kettle-sponsors/releases/tag/v2.0.7
[2.0.6]: https://github.com/kettle-dev/kettle-sponsors/compare/v2.0.5...v2.0.6
[2.0.6t]: https://github.com/kettle-dev/kettle-sponsors/releases/tag/v2.0.6
[2.0.5]: https://github.com/kettle-dev/kettle-sponsors/compare/v2.0.4...v2.0.5
[2.0.5t]: https://github.com/kettle-dev/kettle-sponsors/releases/tag/v2.0.5
[2.0.4]: https://github.com/kettle-dev/kettle-sponsors/compare/v2.0.3...v2.0.4
[2.0.4t]: https://github.com/kettle-dev/kettle-sponsors/releases/tag/v2.0.4
[2.0.3]: https://github.com/kettle-dev/kettle-sponsors/compare/v2.0.2...v2.0.3
[2.0.3t]: https://github.com/kettle-dev/kettle-sponsors/releases/tag/v2.0.3
[2.0.2]: https://github.com/kettle-dev/kettle-sponsors/compare/v2.0.1...v2.0.2
[2.0.2t]: https://github.com/kettle-dev/kettle-sponsors/releases/tag/v2.0.2
[2.0.1]: https://github.com/kettle-dev/kettle-sponsors/compare/v2.0.0...v2.0.1
[2.0.1t]: https://github.com/kettle-dev/kettle-sponsors/releases/tag/v2.0.1
[2.0.0]: https://github.com/kettle-dev/kettle-sponsors/compare/v1.0.0...v2.0.0
[2.0.0t]: https://github.com/kettle-dev/kettle-sponsors/releases/tag/v2.0.0
[1.0.0]: https://github.com/kettle-dev/kettle-sponsors/compare/v0.1.1...v1.0.0
[1.0.0t]: https://github.com/kettle-dev/kettle-sponsors/releases/tag/v1.0.0
[0.1.1]: https://github.com/kettle-dev/kettle-sponsors/compare/v0.1.0...v0.1.1
[0.1.1t]: https://github.com/kettle-dev/kettle-sponsors/releases/tag/v0.1.1
[0.1.0]: https://github.com/kettle-dev/kettle-sponsors/compare/76b3a01f826cb55ef42436774feacc1991c66971...v0.1.0
[0.1.0t]: https://github.com/kettle-dev/kettle-sponsors/releases/tag/v0.1.0
