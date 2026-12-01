<a href="https://github.com/kettle-dev"><img alt="kettle-dev Logo by GitHub" src="https://github.com/kettle-dev.png?size=192" width="14%" align="right"/></a>

# 💎 Kettle::Sponsors

[![Version][👽versioni]][👽version] [![Ruby Users Forum][✉️ruby-forum-top-img]][✉️ruby-forum] [![GitHub tag (latest SemVer)][⛳️tag-img]][⛳️tag] [![License: MIT][📄license-img]][📄license] [![Total downloads][👽dl-ranki]][👽dl-rank] [![CodeCov Test Coverage][🏀codecovi]][🏀codecov] [![Coveralls Test Coverage][🏀coveralls-img]][🏀coveralls] [![QLTY Test Coverage][🏀qlty-covi]][🏀qlty-cov] [![QLTY Maintainability][🏀qlty-mnti]][🏀qlty-mnt] [![CI Heads][🚎3-hd-wfi]][🚎3-hd-wf] [![CI Runtime Dependencies @ HEAD][🚎12-crh-wfi]][🚎12-crh-wf] [![CI Current][🚎11-c-wfi]][🚎11-c-wf] [![CI Truffle Ruby][🚎9-t-wfi]][🚎9-t-wf] [![CI JRuby][🚎10-j-wfi]][🚎10-j-wf] [![Deps Locked][🚎13-🔒️-wfi]][🚎13-🔒️-wf] [![Deps Unlocked][🚎14-🔓️-wfi]][🚎14-🔓️-wf] [![CI Test Coverage][🚎2-cov-wfi]][🚎2-cov-wf] [![CI Style][🚎5-st-wfi]][🚎5-st-wf] [![Apache SkyWalking Eyes License Compatibility Check][🚎15-🪪-wfi]][🚎15-🪪-wf]

`if ci_badges.map(&:color).detect { it != "green"}` ☝️ [let me know on Discord][✉️discord-invite] or [RubyForum][✉️ruby-forum], as I may have missed the notification.

`if ci_badges.map(&:color).all? { it == "green"}` 👇️ send money so I can do more of this. FLOSS maintenance is now my full-time job.

[![OpenCollective Backers][🖇osc-backers-i]][🖇osc-backers] [![OpenCollective Sponsors][🖇osc-sponsors-i]][🖇osc-sponsors] [![Sponsor Me on Github][🖇sponsor-img]][🖇sponsor] [![Liberapay Goal Progress][⛳liberapay-img]][⛳liberapay] [![Donate on PayPal][🖇paypal-img]][🖇paypal] [![Buy me a coffee][🖇buyme-small-img]][🖇buyme] [![Donate at ko-fi.com][🖇kofi-img]][🖇kofi]

<!-- kettle-sponsors:shields:start -->
<a href="#corporate-sponsorship"><img src="https://logos.galtzo.com/assets/images/sponsors/shield/github.svg" alt="compute: GitHub"></a> <a href="#corporate-sponsorship"><img src="https://logos.galtzo.com/assets/images/sponsors/shield/healthsherpa.svg" alt="sponsor: HealthSherpa"></a> <a href="#corporate-sponsorship"><img src="https://logos.galtzo.com/assets/images/sponsors/shield/microsoft.svg" alt="compute: Microsoft"></a>
<!-- kettle-sponsors:shields:end -->

## 🌻 Synopsis <a href="https://discord.gg/3qme4XHNKN"><img alt="Galtzo FLOSS Logo by Aboling0, CC BY-SA 4.0" src="https://logos.galtzo.com/assets/images/galtzo-floss/avatar-128px.svg" width="8%" align="right"/></a> <a href="https://ruby-toolbox.com"><img alt="ruby-lang Logo, Yukihiro Matsumoto, Ruby Visual Identity Team, CC BY-SA 2.5" src="https://logos.galtzo.com/assets/images/ruby-lang/avatar-128px.svg" width="8%" align="right"/></a>

`Kettle::Sponsors` renders, verifies, and publishes responsive corporate sponsor badges (cards and Shields.io-style small pills) for [kettle-jem](https://github.com/structuredmerge/structuredmerge-ruby/tree/main/gems/kettle-jem) and [kettle-family](https://github.com/kettle-dev/kettle-family) managed project READMEs.

### Example Output

Generated from a sample sponsor configuration using `kettle-sponsors` (SVGs hosted in `docs/images/`):

**Responsive sponsor cards** (hybrid desktop/phone layout, embedded logos, contribution kinds, and optional kind-specific animations; switches automatically to `docs/images/phone/` below `600px`):

<a href="https://acme.example"><picture><source media="(max-width: 600px)" srcset="docs/images/phone/acme-corp.svg"><img src="docs/images/acme-corp.svg" align="top" alt="Sponsor: Acme Corp - Cloud infrastructure"></picture></a> <a href="https://northwind.example"><picture><source media="(max-width: 600px)" srcset="docs/images/phone/northwind-labs.svg"><img src="docs/images/northwind-labs.svg" align="top" alt="Sponsor: Northwind Labs - Automated build pipelines and CI runners for open source"></picture></a> <picture><source media="(max-width: 600px)" srcset="docs/images/phone/cedar-pine.svg"><img src="docs/images/cedar-pine.svg" align="top" alt="Sponsor: Cedar &amp; Pine - Core maintainer hours"></picture> <a href="https://beacon.example"><picture><source media="(max-width: 600px)" srcset="docs/images/phone/beacon-oss.svg"><img src="docs/images/beacon-oss.svg" align="top" alt="Sponsor: Beacon OSS"></picture></a>

**Small badge parade** (single-line Shields.io-style offline SVGs for the top of a README):

<a href="https://acme.example"><img src="docs/images/shield/acme-corp.svg" alt="sponsor: Acme Corp"></a> <a href="https://northwind.example"><img src="docs/images/shield/northwind-labs.svg" alt="compute: Northwind Labs"></a> <img src="docs/images/shield/cedar-pine.svg" alt="eng time: Cedar &amp; Pine"> <a href="https://beacon.example"><img src="docs/images/shield/beacon-oss.svg" alt="services: Beacon OSS"></a>

Key features:

- **Embedded sponsor logos (offline or remote fetch)** — Base64-embeds local files (`.svg`, `.png`, `.jpg`, `.webp`) or `data:` URIs directly inside each SVG so logos render reliably inside GitHub README `<img>` tags, with opt-in cached remote HTTP(S) fetching (`fetch_logos: true` / `--fetch-logos`).
- **Financial & in-kind sponsorship kinds** — Supports `financial` (default), `compute`, `time` (`Engineer time`), and `services` with crisp inline vector iconography.
- **Hybrid responsive cards** — Desktop badges display a left logo tile plus inline icon and label (`Financial · since 2026-01`); compact mobile (`phone/`) badges switch to a top-right icon-only pill and truncate long descriptions at 40 characters.
- **Shields.io-style small badges** — Renders offline SVG pills matching all five canonical Shields.io styles (`flat`, `flat-square`, `plastic`, `for-the-badge`, `social`) for top-of-README badge parades.
- **Configurable theme, colors & subsetted fonts** — Customize background, border, text, muted, description, logo tile backdrop, kind accents, metallic coin palette (`gold` / `silver`), CSS font stack (defaulting to `pboling/pboling`'s stack), and optional `pyftsubset`-subsetted embedded `@font-face` fonts.
- **Kind-specific CSS animations** — Animated continuously by default (`animate: always`, with `hover` and `none` modes available; `financial` 3D metallic coins, `compute` ECG heartbeat pulse, `time` glowing keyboard, `services` interlocking gears), honoring `prefers-reduced-motion`.
- **Configurable badge server & local opt-in** — Serves from `https://logos.galtzo.com/assets/images/sponsors` by default, supports custom badge-server repositories (`sponsor_server` with local clone `path`, `dir`, `url`, and `asset_root`), or renders locally into `docs/assets/images/sponsors` for `badge: local` sponsors.
- **Badges-only README slot injection** — Integrates as a `kettle-jem` plugin (or standalone via `kettle-sponsors readme`) using AST-addressable HTML comment blocks (`<!-- kettle-sponsors:shields:start/end -->` and `<!-- kettle-sponsors:cards:start/end -->`) without owning any README headings or prose.
- **Checksum-gated & date-windowed** — Tracks active sponsors and theme settings via `.checksum`, supports inclusive `since`/`until` windows, publishes and syncs deterministically to badge-server registries (`kettle-sponsors publish` / `sync`), and verifies desktop, phone, and shield URLs on demand (`--verify`).

## ✨ Installation

Install the gem and add to the application's Gemfile by executing:

```console
bundle add kettle-sponsors
```

If bundler is not being used to manage dependencies, install the gem by executing:

```console
gem install kettle-sponsors
```

## ⚙️ Configuration

### Enabling the `kettle-jem` Plugin

Add `kettle-sponsors` to the `plugins:` list in `.structuredmerge/kettle-jem.yml`:

```yaml
plugins:
  - kettle-sponsors
```

During bundled templating, `kettle-jem` calls `Kettle::Sponsors.register_kettle_jem_plugin(registrar)`, registering an `after_phase(:remaining_files)` hook that:

1. Runs a one-time migration (`Kettle::Sponsors::Migrator.migrate!`) moving any legacy sponsor keys from `.structuredmerge/kettle-jem.yml` into `.kettle/sponsors.yml` and pruning them from `kettle-jem.yml` so config never drifts between two files.
2. Renders desktop, phone, and shield SVGs into `docs/assets/images/sponsors` for any sponsor configured with `badge: local` (using `theme:` from `.kettle/sponsors.yml`) and records the generated files with `kettle-jem`. Central badges (`badge: central`, the default) require no local files because they are referenced by URL.
3. Populates AST-addressable badge slots in `README.md` (when present) using `Ast::Crispr::Replace` on `html_comment_block` markers, leaving all headings and surrounding copy owned by `kettle-jem` (or the project):
   - `<!-- kettle-sponsors:shields:start -->` .. `<!-- kettle-sponsors:shields:end -->` — small Shields-style badges anchored as a group to `#corporate-sponsorship` by default.
   - `<!-- kettle-sponsors:cards:start -->` .. `<!-- kettle-sponsors:cards:end -->` — larger responsive animated sponsor cards.

### Defining Sponsors

`kettle-sponsors` reads its own independent config file at `.kettle/sponsors.yml` (with top-level `sponsors`, `theme`, `server`, and `readme` sections):

```yaml
theme:
  animate: always
  coin_metal: gold

sponsors:
  - name: Acme Corp
    target_href: https://acme.example
    logo: docs/images/logos/acme-corp.svg
    since: 2026-01-15
    description: Cloud infrastructure
    kind: financial
    badge: local
  - name: Northwind Labs
    target_href: https://northwind.example
    logo: docs/images/logos/northwind-labs.svg
    since: 2026-06-01
    description: Automated build pipelines and CI runners for open source
    kind: compute
    badge: local
  - name: Cedar & Pine
    logo: docs/images/logos/cedar-pine.svg
    since: 2026-03-01
    description: Core maintainer hours
    kind: time
    badge: local
  - name: Beacon OSS
    target_href: https://beacon.example
    logo: docs/images/logos/beacon-oss.svg
    kind: services
    badge: local
```

#### Sponsor Entry Fields

| Field | Required | Default | Description |
|-------|----------|---------|-------------|
| `name` | Yes | — | Sponsor display name (non-empty). Normalized to a lowercase hyphenated slug; duplicate slugs raise `Kettle::Sponsors::Error`. |
| `target_href` | No | `""` | Destination link URL (`http://` or `https://`). When omitted, markup renders `<picture>` / `<img>` without an `<a>` wrapper. |
| `logo` | No | `nil` | Local image path (`.svg`, `.png`, `.jpg`, `.webp`), `data:image/...` URI, or `http(s)://` URL (fetched only when `fetch_logos: true`). Embedded as a `data:` URI inside the SVG. |
| `kind` | No | `"financial"` | Sponsorship type: `"financial"` (`Financial`), `"compute"` (`Compute`), `"time"` (`Engineer time`), or `"services"` (`Services`). Controls the icon, label, accent color, and animation motif. |
| `since` | No | `nil` | First active date (inclusive: `YYYY-MM-DD`, `YYYY-MM`, or `YYYY`, normalized to start of period). Displayed as `since YYYY-MM` (falls back to `sponsor` when omitted). |
| `until` | No | `nil` | Last active date (inclusive: `YYYY-MM-DD`, `YYYY-MM`, or `YYYY`, normalized to end of period). Expired sponsors are excluded from markup, checksums, and verification, and their rendered SVGs are pruned. |
| `description` | No | `""` | Short tagline rendered on the third line (truncated to 40 characters + `…` on `:phone`) and appended to the `alt` attribute. |
| `label` | No | kind short label | Optional custom left-side label for Shields.io-style small badges (defaults to `sponsor`, `compute`, `eng time`, or `services`). |
| `color` | No | kind accent | Optional per-sponsor right-side color override for Shields.io-style small badges. |
| `logo_background` | No | theme `logo_background` | Optional per-sponsor logo tile backdrop color (e.g., `"#ffffff"` or `"transparent"`). |
| `badge` | No | `"central"` | Hosting mode: `"central"` serves SVGs from `Kettle::Sponsors::CENTRAL_BASE`; `"local"` renders SVGs into `Kettle::Sponsors::LOCAL_DIR`. |

#### Badge Variations by Kind & Field

| Variation | Effect on Rendered Badge | Rendered Desktop SVG |
|-----------|--------------------------|----------------------|
| `kind: financial` + logo + `since` + `description` | 3-line card with embedded logo, Financial icon, and 3D gold coin stack motif | ![Acme Corp](docs/images/acme-corp.svg) |
| `kind: compute` + logo + long `description` (`> 40` chars) | Auto-widens on desktop with ECG heartbeat sparkline; truncates with `…` on `:phone` | ![Northwind Labs](docs/images/northwind-labs.svg) |
| `kind: time` + logo + `&` in name, no `target_href` | XML-escaped name, glowing keyboard motif, rendered without an `<a>` wrapper | ![Cedar & Pine](docs/images/cedar-pine.svg) |
| `kind: services` + logo, no `since` or `description` | Compact 2-line card (`52px` tall) with `"sponsor"` subtitle and interlocking gears | ![Beacon OSS](docs/images/beacon-oss.svg) |
| No `logo` configured (`animate: none`) | Clean text-only fallback with no empty left padding | ![Minimal Co](docs/images/examples/no-logo.svg) |

### Theme, Colors, Fonts & Animations

Configure global visual defaults under top-level `theme:` in `.kettle/sponsors.yml`:

```yaml
theme:
  background: "#14211f"
  border: "#25403c"
  text: "#f4efe4"
  muted: "#8fa6a1"
  description: "#c8d6d3"
  logo_background: "#ffffff"
  coin_metal: silver
  label_color: "#555555"
  font: "system-ui,-apple-system,'Segoe UI',Roboto,sans-serif"
  font_file: assets/fonts/Inter-Regular.ttf
  animate: hover
  speed: 1.0
  shield_style: flat
  fetch_logos: false
  logo_cache: tmp/sponsor-logos
  accents:
    financial: "#3fb950"
    compute: "#58a6ff"
    time: "#d2a8ff"
    services: "#f0883e"
```

Example custom theme (`sm-urb-design` dark-teal palette with `coin_metal: silver`):

![Custom themed badge with silver coins](docs/images/examples/themed-silver.svg)

#### Theme Options

| Option | Default | Description |
|--------|---------|-------------|
| `background` | `"#0d1117"` | Card background fill color. |
| `border` | `"#30363d"` | Card border stroke color. |
| `text` | `"#f0f6fc"` | Sponsor display name text color. |
| `muted` | `"#8b949e"` | Subtitle / metadata (`kind · since`) text color. |
| `description` | `"#c9d1d9"` | Description line text color. |
| `logo_background` | `"#ffffff"` | Rounded tile backdrop behind sponsor logos so dark wordmarks stay legible on dark cards; set to `"transparent"` or `"none"` to disable. |
| `accents` | `{financial: "#3fb950", compute: "#58a6ff", time: "#d2a8ff", services: "#f0883e"}` | Per-kind icon, animation, and default Shields right-side accent colors. |
| `coin_metal` | `"gold"` | Metallic 3D coin palette for `financial` animations: `"gold"` or `"silver"`. |
| `label_color` | `"#555555"` | Left-side label fill color for Shields.io-style small badges. |
| `color` | `nil` | Global right-side color override for Shields.io-style small badges (defaults to each sponsor's kind accent). |
| `font` | `"system-ui,-apple-system,'Segoe UI',Roboto,sans-serif"` | CSS `font-family` stack (matches `pboling/pboling`'s SVG font stack). |
| `font_file` | `nil` | Optional path to a `.ttf`, `.otf`, `.woff`, or `.woff2` file. When set, `FontSubsetter` invokes `pyftsubset` (from `fonttools`, if on `PATH`) to subset the font to only the unique characters used in each SVG and embeds `@font-face` as a base64 `data:` URI (falling back to embedding the full source font if `pyftsubset` is unavailable). |
| `font_family` | sanitized `font_file` basename | Custom `@font-face` family name when `font_file` is set. |
| `animate` | `"always"` | Kind-specific animation mode: `"always"` (default — runs continuously inside GitHub README `<img>` tags, where browsers disable `:hover`), `"hover"` (triggers on `svg:hover` — ideal for inline SVGs / `<object>` web embeds), or `"none"`. All animations honor `prefers-reduced-motion: reduce`. |
| `speed` | `1.0` | Animation speed multiplier. Every animation duration and delay is divided by this value, so `2.0` plays twice as fast and `0.5` half as fast as the default pace. (`2.0` restores the pacing from before this option existed — the default was slowed 50% when the option was introduced.) Must be a number greater than 0. |
| `shield_style` | `"flat"` | Small badge style matching Shields.io: `"flat"`, `"flat-square"`, `"plastic"`, `"for-the-badge"`, or `"social"`. |
| `fetch_logos` | `false` | Offline by default (local files and `data:` URIs only). Set `true` (or pass `--fetch-logos`) to download and embed remote `http(s)://` logos. |
| `logo_cache` | `nil` | Optional directory used to cache downloaded remote logos across runs. |
| `card_width` | `nil` (auto) | Optional fixed desktop SVG card width in pixels (`>= 160`) for uniform multi-column grids; long descriptions wrap cleanly across up to 2 lines. |
| `card_height` | `nil` (auto) | Optional minimum desktop SVG card height in pixels (`>= 52`) so single-line and wrapped cards share identical row heights. |
| `phone_width` | `nil` (auto) | Optional fixed phone SVG card width in pixels (`>= 140`) for full-width mobile stacks. |

### Badge Server & README Slot Configuration

Configure a custom badge-server project (such as a local clone of `galtzo-floss/logos` hosted at `logos.galtzo.com`) under top-level `server:`, and optional README badge-slot layout settings under top-level `readme:` in `.kettle/sponsors.yml`:

```yaml
server:
  url: https://logos.galtzo.com          # ENV: KETTLE_SPONSORS_SERVER_URL
  asset_root: assets/images/sponsors     # ENV: KETTLE_SPONSORS_SERVER_ASSET_ROOT
  path: ../logos                         # ENV: KETTLE_SPONSORS_SERVER_PATH
  dir: docs/assets/images/sponsors       # ENV: KETTLE_SPONSORS_SERVER_DIR
  registry: sponsors.yml                 # ENV: KETTLE_SPONSORS_SERVER_REGISTRY

readme:
  shields_anchor: "#corporate-sponsorship" # set false to link each shield to sponsor.href
  card_height: 64                          # optional uniform HTML height for cards
  # card_width: 25%                        # optional HTML width (omitted by default)
  # local_dir: docs/assets/images/sponsors # optional local badge directory override
```

When `url` and `asset_root` are configured, central badges resolve to `<url>/<asset_root>/...` (or set `base_url` / `KETTLE_SPONSORS_SERVER_BASE_URL` directly). When `path` is configured, `kettle-sponsors publish` defaults `--registry` to `<path>/<registry>`, and `kettle-sponsors sync` both updates the registry and renders SVGs directly into `<path>/<dir>`.

#### Legacy Config Migration

`Kettle::Sponsors::Config` reads only the canonical `.kettle/sponsors.yml` schema (`sponsors`, `theme`, `server`, `readme`) and never silently reads legacy keys. Legacy sponsor configuration in `.structuredmerge/kettle-jem.yml` (`readme.corporate_sponsors`, `readme.sponsor_theme`, `readme.sponsor_server`, `readme.sponsor_badges`, plus `url`/`image_src`/`img_src`) is handled through a single one-time migrator (`Kettle::Sponsors::Migrator.migrate!` / `kettle-sponsors migrate`), which writes `.kettle/sponsors.yml` and prunes the migrated keys from `.structuredmerge/kettle-jem.yml` while preserving comments and unrelated config. Both the `kettle-jem` plugin and default CLI runs migrate first before reading `.kettle/sponsors.yml`.

#### Defaults & Constants

| Constant | Default Value | Purpose |
|----------|---------------|---------|
| `Kettle::Sponsors::CONFIG_PATH` | `".kettle/sponsors.yml"` | Canonical config path for the CLI and `kettle-jem` plugin. |
| `Kettle::Sponsors::LEGACY_CONFIG_PATH` | `".structuredmerge/kettle-jem.yml"` | Legacy path migrated once into `CONFIG_PATH` and pruned by `Migrator`. |
| `Kettle::Sponsors::LOCAL_DIR` | `"docs/assets/images/sponsors"` | Default output directory for locally rendered desktop, `phone/`, and `shield/` SVGs plus `.checksum`. |
| `Kettle::Sponsors::CENTRAL_BASE` | `"https://logos.galtzo.com/assets/images/sponsors"` | Base URL for centrally hosted desktop, `phone/`, and `shield/` SVGs. |
| `Kettle::Sponsors::Checksum::FILENAME` | `".checksum"` | File written inside the output directory storing the active-sponsor and theme SHA-256 digest. |

## 🔧 Basic Usage

### Command-Line Interface

The `kettle-sponsors` executable manages rendering, freshness checks, URL verification, and central registry publishing.

#### Render Badges

Render desktop (`<out>/<slug>.svg`), mobile (`<out>/phone/<slug>.svg`), and Shields-style small (`<out>/shield/<slug>.svg`) SVGs for all active sponsors in the config file:

```console
bundle exec kettle-sponsors
```

Customize options from the CLI (overriding any values in the config file):

```console
bundle exec kettle-sponsors --config sponsors.yml --out docs/assets/images/sponsors --fetch-logos --animate always --shield-style for-the-badge --force
```

Stale SVGs from removed or expired sponsors are deleted automatically so the output directory stays in sync with active sponsors.

#### Check Freshness

Verify whether rendered badges match the current active sponsors and theme (useful in CI):

```console
bundle exec kettle-sponsors --check
```

Exits `0` (`sponsors unchanged`) when current, or `1` (`sponsors changed`) when stale or missing.

#### Verify Central Badge URLs

Perform an opt-in HTTP `HEAD` check against the desktop, phone, and shield SVG URLs for every active central sponsor (using the configured `sponsor_server.base_url`):

```console
bundle exec kettle-sponsors --verify
```

Prints `ok      <url>` or `MISSING <url>` for each badge URL. Exits `0` if all are reachable, or `1` if any are missing or unreachable.

#### Publish or Sync to a Badge-Server Repository

Merge sponsors from `.kettle/sponsors.yml` (or `--from PATH`) into a central registry YAML file (defaulting `--registry` to `server.registry_path` when `server.path` or `--server-path` is configured):

```console
bundle exec kettle-sponsors publish --registry path/to/sponsors.yml
```

Publish AND render the merged registry directly into a local badge-server clone's output directory in one step:

```console
bundle exec kettle-sponsors sync --server-path ../logos
```

Entries are merged by slug (incoming wins), registry-only entries are preserved, output is sorted by slug, and `nil`/blank fields plus default `badge: central` / `kind: financial` are omitted. Repeated runs with no changes are a no-op (`registry unchanged`).

#### Migrate Legacy Configuration

Migrate legacy sponsor keys out of `.structuredmerge/kettle-jem.yml` into `.kettle/sponsors.yml` (also runs automatically before default CLI runs and `kettle-jem` plugin execution):

```console
bundle exec kettle-sponsors migrate
```

#### Update README Badge Slots

Populate `<!-- kettle-sponsors:shields:start/end -->` and `<!-- kettle-sponsors:cards:start/end -->` in any Markdown file (also runs automatically during `kettle-jem` templating):

```console
bundle exec kettle-sponsors readme --readme README.md --height 64
```

#### CLI Options & Exit Codes

```text
Usage: kettle-sponsors [migrate|publish|sync|readme] [options]
        --config PATH                sponsors config or registry (default .kettle/sponsors.yml)
        --out DIR                    output directory (default docs/assets/images/sponsors)
        --check                      exit 1 if badges are stale, 0 if current
        --verify                     HEAD-check central badge URLs (network)
        --from PATH                  migrate/publish/sync: source config with sponsors
        --registry PATH              publish/sync: registry file to merge into
        --force                      render even when unchanged
        --fetch-logos                fetch remote http(s) logo URLs and embed them
        --animate MODE               animation mode: none, hover, always
        --shield-style STYLE         small badge style: flat, flat-square, plastic, for-the-badge, social
        --font STACK                 CSS font-family stack
        --font-file PATH             font file to subset via pyftsubset and embed
        --coin-metal METAL           financial coin style: gold, silver
        --server-path PATH           local clone path of badge-server repo (e.g. ../logos)
        --server-dir DIR             output directory inside badge-server repo
        --server-url URL             public origin URL of badge-server site
        --asset-root PATH            URL path prefix where badge-server exposes assets
        --base-url URL               explicit public base URL override for central badges
        --readme PATH                readme: path to README file (default README.md)
        --anchor ANCHOR              readme: shared anchor for shields group ('none' for per-sponsor links)
        --height HEIGHT              readme: uniform HTML height attribute for card badges
        --width WIDTH                readme: HTML width attribute for card badges
```

- Exit `0`: Success (rendered, up to date, all verified URLs reachable, migrated, registry published/synced, or README updated).
- Exit `1`: Badges are stale (`--check`) or one or more central URLs failed verification (`--verify`).
- Exit `2`: Configuration error (`Kettle::Sponsors::Error`) or invalid CLI options.

### Ruby API

#### Load Sponsors, Theme & Server and Build README Markup

```ruby
require "kettle/sponsors"

Kettle::Sponsors::Migrator.migrate!(project_root: Dir.pwd)

loaded   = Kettle::Sponsors::Config.load_all(".kettle/sponsors.yml")
sponsors = loaded[:sponsors]
theme    = loaded[:theme]
server   = loaded[:server]

# Responsive <a href><picture>...</picture></a> card grid with optional uniform height
cards_html = Kettle::Sponsors::Markup.badges(sponsors, central_base: server.base_url, height: 64, today: Date.today)

# Single-line Shields.io-style badge parade anchored as a group to #corporate-sponsorship
parade_html = Kettle::Sponsors::Markup.shields(sponsors, central_base: server.base_url, anchor: "#corporate-sponsorship", today: Date.today)

# Update AST-addressable badge slots in README.md in place (returns true when changed)
Kettle::Sponsors::ReadmeUpdater.update_file("README.md", sponsors: sponsors, server: server, card_height: 64)
```

#### Hybrid Desktop vs. Phone Variants

`Kettle::Sponsors::BadgeRenderer.svg` uses a hybrid layout: `:desktop` shows the inline kind icon + label on the metadata line and optional right-side animation motif, while `:phone` switches to a compact card with a top-right icon-only corner pill and 40-character description truncation:

| Sponsor | `:desktop` (inline icon & label + motif) | `:phone` (compact + icon corner pill) |
|---------|------------------------------------------|---------------------------------------|
| **Acme Corp** (`financial`) | ![Acme Corp desktop](docs/images/acme-corp.svg) | ![Acme Corp phone](docs/images/phone/acme-corp.svg) |
| **Northwind Labs** (`compute`) | ![Northwind Labs desktop](docs/images/northwind-labs.svg) | ![Northwind Labs phone](docs/images/phone/northwind-labs.svg) |
| **Cedar & Pine** (`time`) | ![Cedar & Pine desktop](docs/images/cedar-pine.svg) | ![Cedar & Pine phone](docs/images/phone/cedar-pine.svg) |
| **Beacon OSS** (`services`) | ![Beacon OSS desktop](docs/images/beacon-oss.svg) | ![Beacon OSS phone](docs/images/phone/beacon-oss.svg) |

#### Small Badge Parade — All 5 Shields.io Styles

`Kettle::Sponsors::ShieldRenderer.svg` (or `BadgeRenderer.svg(sponsor, variant: :shield)`) renders all five canonical Shields.io styles offline with embedded logos:

| `shield_style` | Rendered SVG |
|----------------|--------------|
| `flat` (default, `20px`, rounded + gradient) | ![flat shield](docs/images/examples/shield-flat.svg) |
| `flat-square` (`20px`, crisp square edges) | ![flat-square shield](docs/images/examples/shield-flat-square.svg) |
| `plastic` (`18px`, glossy highlight) | ![plastic shield](docs/images/examples/shield-plastic.svg) |
| `for-the-badge` (`28px`, bold uppercase) | ![for-the-badge shield](docs/images/examples/shield-for-the-badge.svg) |
| `social` (`20px`, light pill + speech callout) | ![social shield](docs/images/examples/shield-social.svg) |

#### Render SVGs Programmatically

```ruby
theme = Kettle::Sponsors::Theme.new(
  background: "#14211f",
  border: "#25403c",
  text: "#f4efe4",
  coin_metal: "silver",
  animate: "hover",
  shield_style: "for-the-badge",
  fetch_logos: false
)

# Render individual SVG strings (:desktop, :phone, or :shield)
desktop_svg = Kettle::Sponsors::BadgeRenderer.svg(sponsors.first, variant: :desktop, theme: theme, base_dir: Dir.pwd)
phone_svg   = Kettle::Sponsors::BadgeRenderer.svg(sponsors.first, variant: :phone, theme: theme, base_dir: Dir.pwd)
shield_svg  = Kettle::Sponsors::ShieldRenderer.svg(sponsors.first, style: "flat-square", theme: theme, base_dir: Dir.pwd)

# Render active sponsors to disk (desktop, phone/, and shield/; empty array if unchanged)
written = Kettle::Sponsors::Renderer.render(sponsors, out: Kettle::Sponsors::LOCAL_DIR, theme: theme, base_dir: Dir.pwd)

# Check if output directory is out of date
stale = Kettle::Sponsors::Renderer.stale?(sponsors, out: Kettle::Sponsors::LOCAL_DIR, theme: theme)
```

#### Publish and Verify Programmatically

```ruby
# Merge sponsors into a central registry file (returns true if the file changed)
changed = Kettle::Sponsors::Registry.publish(
  from: ".kettle/sponsors.yml",
  registry: "sponsors.yml"
)

# HEAD-check active central badge URLs (returns Hash{String => Boolean})
results = Kettle::Sponsors::Verifier.verify(sponsors)
```

## 🦷 FLOSS Funding

While kettle-dev tools are free software and will always be, the project would benefit immensely from some funding.
Raising a monthly budget of... "dollars" would make the project more sustainable.

We welcome both individual and corporate sponsors! We also offer a
wide array of funding channels to account for your preferences.
Currently, [Open Collective][🖇osc] is our preferred funding platform.

### Corporate Sponsorship

<!-- kettle-sponsors:cards:start -->
<a href="https://github.com"><picture><source media="(max-width: 600px)" srcset="https://logos.galtzo.com/assets/images/sponsors/phone/github.svg"><img src="https://logos.galtzo.com/assets/images/sponsors/github.svg" align="top" alt="Sponsor: GitHub - Copilot Max"></picture></a> <a href="https://healthsherpa.com"><picture><source media="(max-width: 600px)" srcset="https://logos.galtzo.com/assets/images/sponsors/phone/healthsherpa.svg"><img src="https://logos.galtzo.com/assets/images/sponsors/healthsherpa.svg" align="top" alt="Sponsor: HealthSherpa - GitHub Sponsors"></picture></a> <a href="https://opensource.microsoft.com"><picture><source media="(max-width: 600px)" srcset="https://logos.galtzo.com/assets/images/sponsors/phone/microsoft.svg"><img src="https://logos.galtzo.com/assets/images/sponsors/microsoft.svg" align="top" alt="Sponsor: Microsoft - Azure compute resources"></picture></a>
<!-- kettle-sponsors:cards:end -->

**If you're working in a company that's making significant use of kettle-dev tools we'd
appreciate it if you suggest to your company to become a kettle-dev sponsor.**

### Individual Support

You can support the development of kettle-dev tools via
[GitHub Sponsors][🖇sponsor],
[Liberapay][⛳liberapay],
[Open Collective][🖇osc],
and [PayPal][🖇paypal].

### Open Collective for Individuals

Support us with a monthly donation and help us continue our activities. [[Become a backer](https://opencollective.com/kettle-dev#backer)]

NOTE: [kettle-readme-backers][kettle-readme-backers] updates this list every day, automatically.

<!-- OPENCOLLECTIVE-INDIVIDUALS:START -->
No backers yet. Be the first!
<!-- OPENCOLLECTIVE-INDIVIDUALS:END -->

### Open Collective for Organizations

Become a sponsor and get your logo on our README on GitHub with a link to your site. [[Become a sponsor](https://opencollective.com/kettle-dev#sponsor)]

NOTE: [kettle-readme-backers][kettle-readme-backers] updates this list every day, automatically.

<!-- OPENCOLLECTIVE-ORGANIZATIONS:START -->
No sponsors yet. Be the first!
<!-- OPENCOLLECTIVE-ORGANIZATIONS:END -->

[kettle-readme-backers]: https://github.com/kettle-dev/kettle-sponsors/blob/main/bin/kettle-readme-backers

### Another way to support open-source

I’m driven by a passion to foster a thriving open-source community – a space where people can tackle complex problems, no matter how small. Revitalizing libraries that have fallen into disrepair, and building new libraries focused on solving real-world challenges, are my passions. Maintainers have teeth and need to pay their dentists; after getting laid off in an RIF, I began spending most of my time building open source tools full-time. Your support significantly aids my efforts to provide for my family (including health insurance) and my farm (11 🐔 chickens, 2 🐶 dogs, 3 🐰 rabbits, 8 🐈‍ cats).

If you work at a company that uses my work, please encourage them to support me as a corporate sponsor. My work on gems you use might show up in `bundle fund`.

I’m developing a new library, [floss_funding][🖇floss-funding-gem], designed to empower open-source developers like myself to get paid for the work we do, in a sustainable way. Please give it a look.

**[Floss-Funding.dev][🖇floss-funding.dev]: 👉️ No network calls. 👉️ No tracking. 👉️ No oversight. 👉️ Minimal crypto hashing. 💡 Easily disabled nags**

To join the community or get help, use the RubyForum or Discord. You can send support with the sponsor buttons at the end of this README.

[![Ruby Users Forum][✉️ruby-forum-img]][✉️ruby-forum] [![Live Chat on Discord][✉️discord-invite-img-ftb]][✉️discord-invite]

## 💡 Info you can shake a stick at

| Tokens to Remember | [![Gem name][⛳️name-img]][⛳️gem-name] [![Gem namespace][⛳️namespace-img]][⛳️gem-namespace] |
|-------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Works with JRuby | [![JRuby 10.0 Compat][💎jruby-10.0i]][🚎jruby-10.0-wf] [![JRuby current Compat][💎jruby-c-i]][🚎10-j-wf] [![JRuby HEAD Compat][💎jruby-headi]][🚎3-hd-wf]|
| Works with Truffle Ruby | [![Truffle Ruby 33.0 Compat][💎truby-33.0i]][🚎truby-33.0-wf] [![Truffle Ruby current Compat][💎truby-c-i]][🚎9-t-wf]|
| Works with MRI Ruby 4 | [![Ruby current Compat][💎ruby-c-i]][🚎11-c-wf] [![Ruby HEAD Compat][💎ruby-headi]][🚎3-hd-wf]|
| Works with MRI Ruby 3 | [![Ruby 3.2 Compat][💎ruby-3.2i]][🚎ruby-3.2-wf] [![Ruby 3.3 Compat][💎ruby-3.3i]][🚎ruby-3.3-wf] [![Ruby 3.4 Compat][💎ruby-3.4i]][🚎ruby-3.4-wf]|
| Support & Community | [![Join Me on Daily.dev's RubyFriends][✉️ruby-friends-img]][✉️ruby-friends] [![Get help from RubyForum][✉️ruby-forum-img]][✉️ruby-forum] [![Live Chat on Discord][✉️discord-invite-img-ftb]][✉️discord-invite] [![Get help from me on Upwork][👨🏼‍🏫expsup-upwork-img]][👨🏼‍🏫expsup-upwork] [![Get help from me on Codementor][👨🏼‍🏫expsup-codementor-img]][👨🏼‍🏫expsup-codementor] |
| Source | [![Source on GitLab.com][📜src-gl-img]][📜src-gl] [![Source on CodeBerg.org][📜src-cb-img]][📜src-cb] [![Source on GitHub.com][📜src-gh-img]][📜src-gh] [![The best SHA: dQw4w9WgXcQ!][🧮kloc-img]][🧮kloc] |
| Documentation | [![Current release on RubyDoc.info][📜docs-cr-rd-img]][🚎yard-current] [![YARD on Galtzo.com][📜docs-head-rd-img]][🚎yard-head] [![Maintainer Blog][🚂maint-blog-img]][🚂maint-blog] [![GitLab Wiki][📜gl-wiki-img]][📜gl-wiki] [![GitHub Wiki][📜gh-wiki-img]][📜gh-wiki] |
| Compliance | [![License: MIT][📄license-img]][📄license] [![Apache license compatibility: Category A][📄license-compat-img]][📄license-compat] [![📄ilo-declaration-img]][📄ilo-declaration] [![Security Policy][🔐security-img]][🔐security] [![Contributor Covenant 2.1][🪇conduct-img]][🪇conduct] [![SemVer 2.0.0][📌semver-img]][📌semver] |
| Style | [![Enforced Code Style Linter][💎rlts-img]][💎rlts] [![Keep-A-Changelog 1.0.0][📗keep-changelog-img]][📗keep-changelog] [![Gitmoji Commits][📌gitmoji-img]][📌gitmoji] [![Compatibility appraised by: appraisal2][💎appraisal2-img]][💎appraisal2] |
| Maintainer 🎖️ | [![Follow Me on LinkedIn][💖🖇linkedin-img]][💖🖇linkedin] [![Follow Me on Ruby.Social][💖🐘ruby-mast-img]][💖🐘ruby-mast] [![Follow Me on Bluesky][💖🦋bluesky-img]][💖🦋bluesky] [![Contact Maintainer][🚂maint-contact-img]][🚂maint-contact] [![My technical writing][💖💁🏼‍♂️devto-img]][💖💁🏼‍♂️devto] |
| `...` 💖 | [![Find Me on WellFound:][💖✌️wellfound-img]][💖✌️wellfound] [![Find Me on CrunchBase][💖💲crunchbase-img]][💖💲crunchbase] [![My LinkTree][💖🌳linktree-img]][💖🌳linktree] [![More About Me][💖💁🏼‍♂️aboutme-img]][💖💁🏼‍♂️aboutme] [🧊][💖🧊berg] [🐙][💖🐙hub] [🛖][💖🛖hut] [🧪][💖🧪lab] |

### Compatibility

The gem's declared runtime compatibility floor is MRI Ruby 3.2.0+, with concordant releases of JRuby and TruffleRuby.
CI workflows and Appraisals are generated for MRI Ruby 3.2.0+.
The current MRI CI lane runs on Linux and macOS.
The test floor is configured by `ruby.test_minimum` in `.structuredmerge/kettle-jem.yml`.
When it is higher than the runtime floor, older runtime-compatible Rubies are
not covered by the generated CI or Appraisal matrix.

<a href="https://github.com/kettle-dev"><img alt="kettle-dev Logo by Aboling0, CC BY-SA 4.0" src="https://logos.galtzo.com/assets/images/kettle-dev/avatar-128px.svg" width="14%" align="right"/></a>

The _amazing_ test matrix is powered by the kettle-dev stack.

<details markdown="1">
<summary>How kettle-dev manages complexity in tests</summary>

| Gem | Source | Role | Total downloads |
|-----|--------|------|---------------------|
| [appraisal2](https://clickgems.clickhouse.com/dashboard/appraisal2) | [GitHub](https://github.com/appraisal-rb/appraisal2) | multi-dependency Appraisal matrix generation | [![Total downloads for appraisal2](https://img.shields.io/gem/dt/appraisal2.svg?style=flat-square)](https://clickgems.clickhouse.com/dashboard/appraisal2) |
| [appraisal2-rubocop](https://clickgems.clickhouse.com/dashboard/appraisal2-rubocop) | [GitHub](https://github.com/appraisal-rb/appraisal2-rubocop) | RuboCop Appraisal generator integration | [![Total downloads for appraisal2-rubocop](https://img.shields.io/gem/dt/appraisal2-rubocop.svg?style=flat-square)](https://clickgems.clickhouse.com/dashboard/appraisal2-rubocop) |
| [kettle-dev](https://clickgems.clickhouse.com/dashboard/kettle-dev) | [GitHub](https://github.com/kettle-dev/kettle-dev) | development, release, and CI workflow tooling | [![Total downloads for kettle-dev](https://img.shields.io/gem/dt/kettle-dev.svg?style=flat-square)](https://clickgems.clickhouse.com/dashboard/kettle-dev) |
| [kettle-jem](https://clickgems.clickhouse.com/dashboard/kettle-jem) | [GitHub](https://github.com/kettle-dev/kettle-jem) | Appraisals & CI workflow templates | [![Total downloads for kettle-jem](https://img.shields.io/gem/dt/kettle-jem.svg?style=flat-square)](https://clickgems.clickhouse.com/dashboard/kettle-jem) |
| [kettle-soup-cover](https://clickgems.clickhouse.com/dashboard/kettle-soup-cover) | [GitHub](https://github.com/kettle-dev/kettle-soup-cover) | SimpleCov coverage policy and reporting | [![Total downloads for kettle-soup-cover](https://img.shields.io/gem/dt/kettle-soup-cover.svg?style=flat-square)](https://clickgems.clickhouse.com/dashboard/kettle-soup-cover) |
| [kettle-test](https://clickgems.clickhouse.com/dashboard/kettle-test) | [GitHub](https://github.com/kettle-dev/kettle-test) | standard test runner and coverage harness | [![Total downloads for kettle-test](https://img.shields.io/gem/dt/kettle-test.svg?style=flat-square)](https://clickgems.clickhouse.com/dashboard/kettle-test) |
| [rubocop-lts](https://clickgems.clickhouse.com/dashboard/rubocop-lts) | [GitHub](https://github.com/rubocop-lts/rubocop-lts) | Ruby-version-aware linting | [![Total downloads for rubocop-lts](https://img.shields.io/gem/dt/rubocop-lts.svg?style=flat-square)](https://clickgems.clickhouse.com/dashboard/rubocop-lts) |
| [turbo_tests2](https://clickgems.clickhouse.com/dashboard/turbo_tests2) | [GitHub](https://github.com/galtzo-floss/turbo_tests2) | parallel test execution | [![Total downloads for turbo_tests2](https://img.shields.io/gem/dt/turbo_tests2.svg?style=flat-square)](https://clickgems.clickhouse.com/dashboard/turbo_tests2) |

</details>

### Federated DVCS

<details markdown="1">
 <summary>Find this repo on federated forges (Coming soon!)</summary>

| Federated [DVCS][💎d-in-dvcs] Repository | Status | Issues | PRs | Wiki | CI |
|-------------------------------------------------|-------------------------------------------|-------------------|------------------|-----------------|----------------|
| 🧪 [kettle-dev/kettle-sponsors on GitLab][📜src-gl] | The Truth | [💚][🤝gl-issues] | [💚][🤝gl-pulls] | [💚][📜gl-wiki] | 🐭 Tiny Matrix |
| 🧊 [kettle-dev/kettle-sponsors on CodeBerg][📜src-cb] | An Ethical Mirror ([Donate][🤝cb-donate]) | [💚][🤝cb-issues] | [💚][🤝cb-pulls] | ➖ | ⭕️ No Matrix |
| 🐙 [kettle-dev/kettle-sponsors on GitHub][📜src-gh] | Another Mirror | [💚][🤝gh-issues] | [💚][🤝gh-pulls] | [💚][📜gh-wiki] | 💯 Full Matrix |

</details>

<details markdown="1">
 <summary>👣 How will this project approach the September 2025 hostile takeover of RubyGems? 🚑️</summary>

I've summarized my thoughts in [this blog post](https://dev.to/galtzo/hostile-takeover-of-rubygems-my-thoughts-5hlo).

</details>

### Enterprise Support

[![Lifted through Tidelift](https://tidelift.com/badges/package/rubygems/kettle-sponsors)][🏙️entsup-tidelift-sonar]

Lifted through Tidelift, part of [Sonar][🏙️entsup-tidelift-sonar].

For enterprise support from the maintainer, use [Upwork][👨🏼‍🏫expsup-upwork] or [CodeMentor][👨🏼‍🏫expsup-codementor].

Other support channels:

- [![Ruby Users Forum][✉️ruby-forum-img]][✉️ruby-forum]
- [![Live Chat on Discord][✉️discord-invite-img-ftb]][✉️discord-invite]

## 🔐 Security

See [SECURITY.md][🔐security].

## 🤝 Contributing

If you need some ideas of where to help, you could work on adding more code coverage,
check [issues][🤝gh-issues] or [PRs][🤝gh-pulls], or use the gem and think about how it could be better.

We [![Keep A Changelog][📗keep-changelog-img]][📗keep-changelog] so if you make changes, remember to update it.

See [CONTRIBUTING.md][🤝contributing] for more detailed instructions.

### 🚀 Release Instructions

See [CONTRIBUTING.md][🤝contributing].

### Code Coverage

<details markdown="1">
<summary>Coverage service badges</summary>

[![Coverage Graph][🏀codecov-g]][🏀codecov]

[![Coveralls Test Coverage][🏀coveralls-img]][🏀coveralls]

[![QLTY Test Coverage][🏀qlty-covi]][🏀qlty-cov]

</details>

### 🪇 Code of Conduct

Everyone interacting with this project's codebases, issue trackers,
chat rooms and mailing lists agrees to follow the [![Contributor Covenant 2.1][🪇conduct-img]][🪇conduct].

## 🌈 Contributors

[![Contributors][🖐contributors-img]][🖐contributors]

Made with [contributors-img][🖐contrib-rocks].

Also see GitLab Contributors: [https://gitlab.com/kettle-dev/kettle-sponsors/-/graphs/main][🚎contributors-gl]

## 📌 Versioning

This library follows [![Semantic Versioning 2.0.0][📌semver-img]][📌semver] for its public API where practical.
For most applications, prefer the [Pessimistic Version Constraint][📌pvc] with two digits of precision.

For example:

```ruby
spec.add_dependency("kettle-sponsors", "~> 1.0")
```

<details markdown="1">
<summary>📌 Is "Platform Support" part of the public API? More details inside.</summary>

Dropping support for a platform can be a breaking change for affected users.
If a release changes supported platforms, it should be called out clearly in the changelog and versioned with that impact in mind.

To get a better understanding of how SemVer is intended to work over a project's lifetime,
read this article from the creator of SemVer:

- ["Major Version Numbers are Not Sacred"][📌major-versions-not-sacred]

</details>

See [CHANGELOG.md][📌changelog] for a list of releases.

## 📄 License

The gem is available as open source under the terms of
the [MIT](https://github.com/kettle-dev/kettle-sponsors/blob/main/MIT.md) [![License: MIT][📄license-img]][📄license-ref].

### © Copyright

See [LICENSE.md][📄license] for the official copyright notice.

<details markdown="1">
<summary>Copyright holders</summary>

- Copyright (c) 2026 Peter H. Boling

</details>

### Please give the project a star ⭐ ♥.

Many parts of this project are actively managed by a [kettle-jem](https://github.com/structuredmerge/structuredmerge-ruby/tree/main/gems/kettle-jem) smart template utilizing [StructuredMerge.org](https://structuredmerge.org) merge contracts.

If this project helps you, please consider supporting the maintainer. This is not gated on the project's license; it appears in every README:

[![Sponsor kettle-dev/kettle-sponsors on Open Source Collective][🖇osc-all-bottom-img]][🖇osc] 💌 [![Sponsor me on GitHub Sponsors][🖇sponsor-bottom-img]][🖇sponsor] 💌 [![Sponsor me on Liberapay][⛳liberapay-bottom-img]][⛳liberapay] 💌 [![Donate on PayPal][🖇paypal-bottom-img]][🖇paypal] 💌 [![Buy me a coffee][🖇buyme-small-img]][🖇buyme] 💌 [![Donate at ko-fi.com][🖇kofi-img]][🖇kofi]

Thanks for RTFM. ☺️

[⛳liberapay-img]: https://img.shields.io/liberapay/goal/pboling.svg?logo=liberapay&color=a51611&style=flat
[⛳liberapay-bottom-img]: https://img.shields.io/liberapay/goal/pboling.svg?style=for-the-badge&logo=liberapay&color=a51611
[⛳liberapay]: https://liberapay.com/pboling/donate
[🖇osc-all-img]: https://img.shields.io/opencollective/all/kettle-dev
[🖇osc-sponsors-img]: https://img.shields.io/opencollective/sponsors/kettle-dev
[🖇osc-backers-img]: https://img.shields.io/opencollective/backers/kettle-dev
[🖇osc-backers]: https://opencollective.com/kettle-dev#backer
[🖇osc-backers-i]: https://opencollective.com/kettle-dev/backers/badge.svg?style=flat
[🖇osc-sponsors]: https://opencollective.com/kettle-dev#sponsor
[🖇osc-sponsors-i]: https://opencollective.com/kettle-dev/sponsors/badge.svg?style=flat
[🖇osc-all-bottom-img]: https://img.shields.io/opencollective/all/kettle-dev?style=for-the-badge
[🖇osc-sponsors-bottom-img]: https://img.shields.io/opencollective/sponsors/kettle-dev?style=for-the-badge
[🖇osc-backers-bottom-img]: https://img.shields.io/opencollective/backers/kettle-dev?style=for-the-badge
[🖇osc]: https://opencollective.com/kettle-dev
[🖇sponsor-img]: https://img.shields.io/badge/Sponsor_Me!-pboling.svg?style=social&logo=github
[🖇sponsor-bottom-img]: https://img.shields.io/badge/Sponsor_Me!-pboling-blue?style=for-the-badge&logo=github
[🖇sponsor]: https://github.com/sponsors/pboling
[🖇kofi-img]: https://img.shields.io/badge/ko--fi-%E2%9C%93-a51611.svg?style=flat
[🖇kofi]: https://ko-fi.com/pboling
[🖇buyme-small-img]: https://img.shields.io/badge/buy_me_a_coffee-%E2%9C%93-a51611.svg?style=flat
[🖇buyme-img]: https://img.buymeacoffee.com/button-api/?text=Buy%20me%20a%20latte&emoji=&slug=pboling&button_colour=FFDD00&font_colour=000000&font_family=Cookie&outline_colour=000000&coffee_colour=ffffff
[🖇buyme]: https://www.buymeacoffee.com/pboling
[🖇paypal-img]: https://img.shields.io/badge/donate-paypal-a51611.svg?style=flat&logo=paypal
[🖇paypal-bottom-img]: https://img.shields.io/badge/donate-paypal-a51611.svg?style=for-the-badge&logo=paypal&color=0A0A0A
[🖇paypal]: https://www.paypal.com/paypalme/peterboling
[🖇floss-funding.dev]: https://floss-funding.dev
[🖇floss-funding-gem]: https://github.com/galtzo-floss/floss_funding
[✉️discord-invite]: https://discord.gg/3qme4XHNKN
[✉️discord-invite-img-ftb]: https://img.shields.io/discord/1373797679469170758?style=for-the-badge&logo=discord
[✉️ruby-friends-img]: https://img.shields.io/badge/daily.dev-%F0%9F%92%8E_Ruby_Friends-0A0A0A?style=for-the-badge&logo=dailydotdev&logoColor=white
[✉️ruby-friends]: https://app.daily.dev/squads/rubyfriends
[✉️ruby-forum-top-img]: https://img.shields.io/discourse/topics?server=https%3A%2F%2Fwww.rubyforum.org&style=flat&logo=discourse&label=Ruby%20Users%20Forum
[✉️ruby-forum-img]: https://img.shields.io/discourse/topics?server=https%3A%2F%2Fwww.rubyforum.org&style=for-the-badge&logo=discourse&label=Ruby%20Users%20Forum
[✉️ruby-forum]: https://www.rubyforum.org/tag/kettle-dev

[✇bundle-group-pattern]: https://gist.github.com/pboling/4564780
[⛳️gem-namespace]: https://github.com/kettle-dev/kettle-sponsors
[⛳️namespace-img]: https://img.shields.io/badge/namespace-Kettle::Sponsors-3C2D2D.svg?style=square&logo=ruby&logoColor=white
[⛳️gem-name]: https://clickgems.clickhouse.com/dashboard/kettle-sponsors
[⛳️name-img]: https://img.shields.io/badge/name-kettle--sponsors-3C2D2D.svg?style=square&logo=rubygems&logoColor=red
[⛳️tag-img]: https://img.shields.io/github/tag/kettle-dev/kettle-sponsors.svg
[⛳️tag]: https://github.com/kettle-dev/kettle-sponsors/releases
[🚂maint-blog]: http://www.railsbling.com/tags/kettle-sponsors
[🚂maint-blog-img]: https://img.shields.io/badge/blog-railsbling-0093D0.svg?style=for-the-badge&logo=rubyonrails&logoColor=orange
[🚂maint-contact]: http://www.railsbling.com/contact
[🚂maint-contact-img]: https://img.shields.io/badge/Contact-Maintainer-0093D0.svg?style=flat&logo=rubyonrails&logoColor=red
[💖🖇linkedin]: http://www.linkedin.com/in/peterboling
[💖🖇linkedin-img]: https://img.shields.io/badge/LinkedIn-Profile-0B66C2?style=flat&logo=newjapanprowrestling
[💖✌️wellfound]: https://wellfound.com/u/peter-boling
[💖✌️wellfound-img]: https://img.shields.io/badge/peter--boling-orange?style=flat&logo=wellfound
[💖💲crunchbase]: https://www.crunchbase.com/person/peter-boling
[💖💲crunchbase-img]: https://img.shields.io/badge/peter--boling-purple?style=flat&logo=crunchbase
[💖🐘ruby-mast]: https://ruby.social/@galtzo
[💖🐘ruby-mast-img]: https://img.shields.io/mastodon/follow/109447111526622197?domain=https://ruby.social&style=flat&logo=mastodon&label=Ruby%20@galtzo
[💖🦋bluesky]: https://bsky.app/profile/galtzo.com
[💖🦋bluesky-img]: https://img.shields.io/badge/@galtzo.com-0285FF?style=flat&logo=bluesky&logoColor=white
[💖🌳linktree]: https://linktr.ee/galtzo
[💖🌳linktree-img]: https://img.shields.io/badge/galtzo-purple?style=flat&logo=linktree
[💖💁🏼‍♂️devto]: https://dev.to/galtzo
[💖💁🏼‍♂️devto-img]: https://img.shields.io/badge/dev.to-0A0A0A?style=flat&logo=devdotto&logoColor=white
[💖💁🏼‍♂️aboutme]: https://about.me/peter.boling
[💖💁🏼‍♂️aboutme-img]: https://img.shields.io/badge/about.me-0A0A0A?style=flat&logo=aboutme&logoColor=white
[💖🧊berg]: https://codeberg.org/pboling
[💖🐙hub]: https://github.org/pboling
[💖🛖hut]: https://sr.ht/~galtzo/
[💖🧪lab]: https://gitlab.com/pboling
[🏙️entsup-tidelift-sonar]: https://blog.tidelift.com/tidelift-joins-sonar
[👨🏼‍🏫expsup-upwork]: https://www.upwork.com/freelancers/~014942e9b056abdf86?mp_source=share
[👨🏼‍🏫expsup-upwork-img]: https://img.shields.io/badge/UpWork-13544E?style=for-the-badge&logo=Upwork&logoColor=white
[👨🏼‍🏫expsup-codementor]: https://www.codementor.io/peterboling?utm_source=github&utm_medium=button&utm_term=peterboling&utm_campaign=github
[👨🏼‍🏫expsup-codementor-img]: https://img.shields.io/badge/CodeMentor-Get_Help-1abc9c?style=for-the-badge&logo=CodeMentor&logoColor=white
[💁🏼‍♂️peterboling]: http://www.peterboling.com
[🚂railsbling]: http://www.railsbling.com
[📜src-gl-img]: https://img.shields.io/badge/GitLab-FBA326?style=for-the-badge&logo=Gitlab&logoColor=orange
[📜src-gl]: https://gitlab.com/kettle-dev/kettle-sponsors
[📜src-cb-img]: https://img.shields.io/badge/CodeBerg-4893CC?style=for-the-badge&logo=CodeBerg&logoColor=blue
[📜src-cb]: https://codeberg.org/kettle-dev/kettle-sponsors
[📜src-gh-img]: https://img.shields.io/badge/GitHub-238636?style=for-the-badge&logo=GitHub&logoColor=green
[📜src-gh]: https://github.com/kettle-dev/kettle-sponsors
[📜docs-cr-rd-img]: https://img.shields.io/badge/RubyDoc-Current_Release-943CD2?style=for-the-badge&logo=readthedocs&logoColor=white
[📜docs-head-rd-img]: https://img.shields.io/badge/YARD_on_Galtzo.com-HEAD-943CD2?style=for-the-badge&logo=readthedocs&logoColor=white
[📜gl-wiki]: https://gitlab.com/kettle-dev/kettle-sponsors/-/wikis/home
[📜gh-wiki]: https://github.com/kettle-dev/kettle-sponsors/wiki
[📜gl-wiki-img]: https://img.shields.io/badge/wiki-gitlab-943CD2.svg?style=for-the-badge&logo=gitlab&logoColor=white
[📜gh-wiki-img]: https://img.shields.io/badge/wiki-github-943CD2.svg?style=for-the-badge&logo=github&logoColor=white
[👽dl-rank]: https://clickgems.clickhouse.com/dashboard/kettle-sponsors
[👽dl-ranki]: https://img.shields.io/gem/dt/kettle-sponsors.svg
[👽version]: https://clickgems.clickhouse.com/dashboard/kettle-sponsors
[👽versioni]: https://img.shields.io/gem/v/kettle-sponsors.svg
[🏀qlty-mnt]: https://qlty.sh/gh/kettle-dev/projects/kettle-sponsors
[🏀qlty-mnti]: https://qlty.sh/gh/kettle-dev/projects/kettle-sponsors/maintainability.svg
[🏀qlty-cov]: https://qlty.sh/gh/kettle-dev/projects/kettle-sponsors/metrics/code?sort=coverageRating
[🏀qlty-covi]: https://qlty.sh/gh/kettle-dev/projects/kettle-sponsors/coverage.svg
[🏀codecov]: https://codecov.io/gh/kettle-dev/kettle-sponsors
[🏀codecovi]: https://codecov.io/gh/kettle-dev/kettle-sponsors/graph/badge.svg
[🏀coveralls]: https://coveralls.io/github/kettle-dev/kettle-sponsors?branch=main
[🏀coveralls-img]: https://coveralls.io/repos/github/kettle-dev/kettle-sponsors/badge.svg?branch=main
[🚎ruby-3.2-wf]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/ruby-3.2.yml
[🚎ruby-3.3-wf]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/ruby-3.3.yml
[🚎ruby-3.4-wf]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/ruby-3.4.yml
[🚎jruby-10.0-wf]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/jruby-10.0.yml
[🚎truby-33.0-wf]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/truffleruby-33.0.yml
[🚎2-cov-wf]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/coverage.yml
[🚎2-cov-wfi]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/coverage.yml/badge.svg
[🚎3-hd-wf]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/heads.yml
[🚎3-hd-wfi]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/heads.yml/badge.svg
[🚎5-st-wf]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/style.yml
[🚎5-st-wfi]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/style.yml/badge.svg
[🚎9-t-wf]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/truffle.yml
[🚎9-t-wfi]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/truffle.yml/badge.svg
[🚎10-j-wf]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/jruby.yml
[🚎10-j-wfi]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/jruby.yml/badge.svg
[🚎11-c-wf]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/current.yml
[🚎11-c-wfi]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/current.yml/badge.svg
[🚎12-crh-wf]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/dep-heads.yml
[🚎12-crh-wfi]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/dep-heads.yml/badge.svg
[🚎13-🔒️-wf]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/locked_deps.yml
[🚎13-🔒️-wfi]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/locked_deps.yml/badge.svg
[🚎14-🔓️-wf]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/unlocked_deps.yml
[🚎14-🔓️-wfi]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/unlocked_deps.yml/badge.svg
[🚎15-🪪-wf]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/license-eye.yml
[🚎15-🪪-wfi]: https://github.com/kettle-dev/kettle-sponsors/actions/workflows/license-eye.yml/badge.svg
[💎ruby-3.2i]: https://img.shields.io/badge/Ruby-3.2-CC342D?style=for-the-badge&logo=ruby&logoColor=white
[💎ruby-3.3i]: https://img.shields.io/badge/Ruby-3.3-CC342D?style=for-the-badge&logo=ruby&logoColor=white
[💎ruby-3.4i]: https://img.shields.io/badge/Ruby-3.4-CC342D?style=for-the-badge&logo=ruby&logoColor=white
[💎ruby-c-i]: https://img.shields.io/badge/Ruby-current-CC342D?style=for-the-badge&logo=ruby&logoColor=green
[💎ruby-headi]: https://img.shields.io/badge/Ruby-HEAD-CC342D?style=for-the-badge&logo=ruby&logoColor=blue
[💎truby-33.0i]: https://img.shields.io/badge/Truffle_Ruby-33.0-34BCB1?style=for-the-badge&logo=ruby&logoColor=pink
[💎truby-c-i]: https://img.shields.io/badge/Truffle_Ruby-current-34BCB1?style=for-the-badge&logo=ruby&logoColor=green
[💎jruby-10.0i]: https://img.shields.io/badge/JRuby-10.0-FBE742?style=for-the-badge&logo=ruby&logoColor=red
[💎jruby-c-i]: https://img.shields.io/badge/JRuby-current-FBE742?style=for-the-badge&logo=ruby&logoColor=green
[💎jruby-headi]: https://img.shields.io/badge/JRuby-HEAD-FBE742?style=for-the-badge&logo=ruby&logoColor=blue
[🤝gh-issues]: https://github.com/kettle-dev/kettle-sponsors/issues
[🤝gh-pulls]: https://github.com/kettle-dev/kettle-sponsors/pulls
[🤝gl-issues]: https://gitlab.com/kettle-dev/kettle-sponsors/-/issues
[🤝gl-pulls]: https://gitlab.com/kettle-dev/kettle-sponsors/-/merge_requests
[🤝cb-issues]: https://codeberg.org/kettle-dev/kettle-sponsors/issues
[🤝cb-pulls]: https://codeberg.org/kettle-dev/kettle-sponsors/pulls
[🤝cb-donate]: https://donate.codeberg.org/
[🤝contributing]: https://github.com/kettle-dev/kettle-sponsors/blob/main/CONTRIBUTING.md
[🏀codecov-g]: https://codecov.io/gh/kettle-dev/kettle-sponsors/graph/badge.svg
[🖐contrib-rocks]: https://contrib.rocks
[🖐contributors]: https://github.com/kettle-dev/kettle-sponsors/graphs/contributors
[🖐contributors-img]: https://contrib.rocks/image?repo=kettle-dev/kettle-sponsors
[🚎contributors-gl]: https://gitlab.com/kettle-dev/kettle-sponsors/-/graphs/main
[🪇conduct]: https://github.com/kettle-dev/kettle-sponsors/blob/main/CODE_OF_CONDUCT.md
[🪇conduct-img]: https://img.shields.io/badge/Contributor_Covenant-2.1-259D6C.svg
[📌pvc]: http://guides.rubygems.org/patterns/#pessimistic-version-constraint
[📌semver]: https://semver.org/spec/v2.0.0.html
[📌semver-img]: https://img.shields.io/badge/semver-2.0.0-259D6C.svg?style=flat
[📌semver-breaking]: https://github.com/semver/semver/issues/716#issuecomment-869336139
[📌major-versions-not-sacred]: https://tom.preston-werner.com/2022/05/23/major-version-numbers-are-not-sacred.html
[📌changelog]: https://github.com/kettle-dev/kettle-sponsors/blob/main/CHANGELOG.md
[📗keep-changelog]: https://keepachangelog.com/en/1.0.0/
[📗keep-changelog-img]: https://img.shields.io/badge/keep--a--changelog-1.0.0-34495e.svg?style=flat
[📌gitmoji]: https://gitmoji.dev
[📌gitmoji-img]: https://img.shields.io/badge/gitmoji_commits-%20%F0%9F%98%9C%20%F0%9F%98%8D-34495e.svg?style=flat-square
[🧮kloc]: https://www.youtube.com/watch?v=dQw4w9WgXcQ
[🧮kloc-img]: https://img.shields.io/badge/KLOC-1.207-FFDD67.svg?style=for-the-badge&logo=YouTube&logoColor=blue
[🔐security]: https://github.com/kettle-dev/kettle-sponsors/blob/main/SECURITY.md
[🔐security-img]: https://img.shields.io/badge/security-policy-259D6C.svg?style=flat
[📄copyright-notice-explainer]: https://opensource.stackexchange.com/questions/5778/why-do-licenses-such-as-the-mit-license-specify-a-single-year
[📄license]: LICENSE.md
[📄license-ref]: https://github.com/kettle-dev/kettle-sponsors/blob/main/MIT.md
[📄license-img]: https://img.shields.io/badge/License-MIT-259D6C.svg
[📄license-compat]: https://www.apache.org/legal/resolved.html#category-a
[📄license-compat-img]: https://img.shields.io/badge/Apache_Compatible:_Category_A-%E2%9C%93-259D6C.svg?style=flat&logo=Apache

[📄ilo-declaration]: https://www.ilo.org/declaration/lang--en/index.htm
[📄ilo-declaration-img]: https://img.shields.io/badge/ILO_Fundamental_Principles-✓-259D6C.svg?style=flat
[🚎yard-current]: http://rubydoc.info/gems/kettle-sponsors
[🚎yard-head]: https://kettle-sponsors.galtzo.com
[💎stone_checksums]: https://github.com/galtzo-floss/stone_checksums
[💎SHA_checksums]: https://gitlab.com/kettle-dev/kettle-sponsors/-/tree/main/checksums
[💎rlts]: https://github.com/rubocop-lts/rubocop-lts
[💎rlts-img]: https://img.shields.io/badge/code_style_&_linting-rubocop--lts-34495e.svg?plastic&logo=ruby&logoColor=white
[💎appraisal2]: https://github.com/appraisal-rb/appraisal2
[💎appraisal2-img]: https://img.shields.io/badge/appraised_by-appraisal2-34495e.svg?plastic&logo=ruby&logoColor=white
[💎d-in-dvcs]: https://railsbling.com/posts/dvcs/put_the_d_in_dvcs/

<!-- kettle-jem:metadata:start -->
| Field | Value |
|---|---|
| Package | kettle-sponsors |
| Description | 💎 Renders, verifies, and publishes sponsor badges (central or locally hosted SVGs) for kettle-jem and kettle-family managed project READMEs. |
| Homepage | https://github.com/kettle-dev/kettle-sponsors |
| Source | https://github.com/kettle-dev/kettle-sponsors |
| License | `MIT` |
| Funding | https://github.com/sponsors/pboling, https://ko-fi.com/pboling, https://liberapay.com/pboling/donate, https://opencollective.com/kettle-dev, https://thanks.dev/u/gh/pboling, https://www.buymeacoffee.com/pboling |
<!-- kettle-jem:metadata:end -->
