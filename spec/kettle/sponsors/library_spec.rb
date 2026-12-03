# frozen_string_literal: true

require "tmpdir"
require "stringio"

RSpec.describe Kettle::Sponsors do
  let(:today) { Date.new(2026, 11, 19) }
  let(:svg_logo_data) do
    "data:image/svg+xml;base64,#{['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 10 10"><circle cx="5" cy="5" r="4"/></svg>'].pack("m0")}"
  end
  let(:gh) do
    Kettle::Sponsors::Sponsor.from_h(
      "name" => "GitHub",
      "target_href" => "https://github.com",
      "since" => "2026-08-29",
      "description" => "Copilot Max",
      "kind" => "compute",
      "logo" => svg_logo_data
    )
  end
  let(:expired) do
    Kettle::Sponsors::Sponsor.from_h(
      "name" => "Old & Co",
      "target_href" => "https://old.example",
      "until" => "2026-01-01"
    )
  end

  describe Kettle::Sponsors::Sponsor do
    it "normalizes canonical fields, kind, logo, slug and window" do
      expect(gh.href).to eq("https://github.com")
      expect(gh.slug).to eq("github")
      expect(gh.kind).to eq("compute")
      expect(gh.logo).to eq(svg_logo_data)
      expect(gh).to be_active(today)
      expect(expired).not_to be_active(today)
      expect(expired.kind).to eq("financial")
    end

    it "ignores legacy aliases in canonical Sponsor.from_h" do
      s = described_class.from_h("name" => "A", "url" => "https://old.example", "image_src" => "logos/a.svg")
      expect(s.href).to eq("")
      expect(s.logo).to be_nil
    end

    it "accepts YYYY-MM and YYYY partial dates using start-of-period for since and end-of-period for until" do
      ym = described_class.from_h("name" => "SerpApi", "since" => "2026-08", "until" => "2026-02")
      expect(ym.since).to eq(Date.new(2026, 8, 1))
      expect(ym.until_date).to eq(Date.new(2026, 2, 28))

      y = described_class.from_h("name" => "Annual", "since" => "2025", "until" => "2027")
      expect(y.since).to eq(Date.new(2025, 1, 1))
      expect(y.until_date).to eq(Date.new(2027, 12, 31))
    end

    it "rejects invalid links, badge modes, kinds, dates, and logo schemes" do
      expect { described_class.from_h("name" => "") }.to raise_error(Kettle::Sponsors::Error)
      expect { described_class.from_h("name" => "X", "target_href" => "javascript:alert(1)") }.to raise_error(Kettle::Sponsors::Error)
      expect { described_class.from_h("name" => "X", "badge" => "nope") }.to raise_error(Kettle::Sponsors::Error)
      expect { described_class.from_h("name" => "X", "kind" => "magic") }.to raise_error(Kettle::Sponsors::Error)
      expect { described_class.from_h("name" => "X", "since" => "not-a-date") }.to raise_error(Kettle::Sponsors::Error)
      expect { described_class.from_h("name" => "X", "logo" => "javascript:alert(1)") }.to raise_error(Kettle::Sponsors::Error)
    end
  end

  describe Kettle::Sponsors::Theme do
    it "uses pboling sans font stack, gold coins, and always animation by default" do
      theme = described_class.new
      expect(theme.font).to eq(described_class::DEFAULT_FONT)
      expect(theme.background).to eq("#0d1117")
      expect(theme.coin_metal).to eq("gold")
      expect(theme.coin_palette[:face_mid]).to eq("#f5c542")
      expect(theme.animate).to eq("always")
      expect(theme).to be_animated
      expect(theme).not_to be_fetch_logos
      expect(described_class.new(animate: "none")).not_to be_animated
    end

    it "supports custom colors, silver coins, accents, and #with overrides" do
      theme = described_class.from_h(
        "background" => "#14211f",
        "border" => "#25403c",
        "text" => "#f4efe4",
        "muted" => "#8fa6a1",
        "description" => "#c8d6d3",
        "logo_background" => "transparent",
        "coin_metal" => "silver",
        "accents" => {"compute" => "#4fc3b3"},
        "animate" => "hover",
        "shield_style" => "for-the-badge",
        "fetch_logos" => true
      )
      expect(theme.accent_for("compute")).to eq("#4fc3b3")
      expect(theme.accent_for("financial")).to eq("#3fb950")
      expect(theme.coin_palette[:face_mid]).to eq("#d0d7de")
      expect(theme).to be_animated
      expect(theme).to be_fetch_logos

      copy = theme.with(animate: "always", shield_style: "social")
      expect(copy.animate).to eq("always")
      expect(copy.shield_style).to eq("social")
      expect(copy.background).to eq("#14211f")
    end

    it "rejects invalid animate, shield_style, coin_metal, and dimension values" do
      expect { described_class.new(animate: "bounce") }.to raise_error(Kettle::Sponsors::Error)
      expect { described_class.new(shield_style: "round") }.to raise_error(Kettle::Sponsors::Error)
      expect { described_class.new(coin_metal: "bronze") }.to raise_error(Kettle::Sponsors::Error)
      expect { described_class.new(card_width: 100) }.to raise_error(Kettle::Sponsors::Error)
      expect { described_class.new(card_height: 20) }.to raise_error(Kettle::Sponsors::Error)
      expect { described_class.new(phone_width: "wide") }.to raise_error(Kettle::Sponsors::Error)

      sized = described_class.from_h("card_width" => 432, "card_height" => 78, "phone_width" => 386)
      expect([sized.card_width, sized.card_height, sized.phone_width]).to eq([432, 78, 386])
      expect(sized.to_h).to include("card_width" => 432, "card_height" => 78, "phone_width" => 386)
    end

    it "defaults speed to 1.0, accepts numeric strings, and validates positivity" do
      expect(described_class.new.speed).to eq(1.0)
      expect(described_class.new(speed: 2.0).speed).to eq(2.0)
      expect(described_class.from_h("speed" => "0.5").speed).to eq(0.5)

      expect { described_class.new(speed: 0) }.to raise_error(Kettle::Sponsors::Error)
      expect { described_class.new(speed: -1) }.to raise_error(Kettle::Sponsors::Error)
      expect { described_class.new(speed: "fast") }.to raise_error(Kettle::Sponsors::Error)

      copy = described_class.new(speed: 1.5).with(animate: "hover")
      expect(copy.speed).to eq(1.5)
      expect(copy.to_h).to include("speed" => 1.5)
    end
  end

  describe Kettle::Sponsors::Animations do
    it "scales animation durations and delays by theme.speed" do
      default_css = described_class.build("compute", width: 440, height: 92, theme: Kettle::Sponsors::Theme.new)[:css]
      expect(default_css).to include("ks-ecg 3.6s")

      fast_css = described_class.build("compute", width: 440, height: 92, theme: Kettle::Sponsors::Theme.new(speed: 2.0))[:css]
      expect(fast_css).to include("ks-ecg 1.8s")

      slow_css = described_class.build("financial", width: 440, height: 92, theme: Kettle::Sponsors::Theme.new(speed: 0.5))[:css]
      expect(slow_css).to include("ks-fall 10.4s")

      time_css = described_class.build("time", width: 440, height: 92, theme: Kettle::Sponsors::Theme.new)[:css]
      expect(time_css).to include("ks-type 4.6s ease-out -0.4s")
    end
  end

  describe Kettle::Sponsors::BadgeServer do
    it "defaults to logos.galtzo.com and standard layout" do
      server = described_class.new
      expect(server.url).to eq("https://logos.galtzo.com")
      expect(server.asset_root).to eq("assets/images/sponsors")
      expect(server.base_url).to eq(Kettle::Sponsors::CENTRAL_BASE)
      expect(server.dir).to eq(Kettle::Sponsors::LOCAL_DIR)
      expect(server.registry).to eq("sponsors.yml")
      expect(server.path).to be_nil
      expect(server).not_to be_local_clone
      expect(server.output_dir).to be_nil
      expect(server.registry_path).to be_nil
    end

    it "resolves local clone coordinates, asset_root, base_url, and ENV overrides" do
      Dir.mktmpdir do |dir|
        clone = File.join(dir, "logos")
        FileUtils.mkdir_p(clone)

        server = described_class.from_h(
          {
            "url" => "https://badges.example.org/",
            "asset_root" => "/sponsors/",
            "path" => "logos",
            "dir" => "public/sponsors",
            "registry" => "data/sponsors.yml"
          },
          env: {}
        )
        expect(server.base_url).to eq("https://badges.example.org/sponsors")
        expect(server.local_clone?(base_dir: dir)).to be(true)
        expect(server.output_dir(base_dir: dir)).to eq(File.join(clone, "public/sponsors"))
        expect(server.registry_path(base_dir: dir)).to eq(File.join(clone, "data/sponsors.yml"))
        expect(server.to_h["base_url"]).to eq("https://badges.example.org/sponsors")

        root_only = server.with(asset_root: "")
        expect(root_only.base_url).to eq("https://badges.example.org")

        env_server = described_class.from_h(
          nil,
          env: {
            "KETTLE_SPONSORS_SERVER_BASE_URL" => "https://cdn.example.org/badges/",
            "KETTLE_SPONSORS_SERVER_PATH" => clone
          }
        )
        expect(env_server.base_url).to eq("https://cdn.example.org/badges")
        expect(env_server.clone_path).to eq(clone)
      end
    end

    it "rejects non-http(s) url and base_url values" do
      expect { described_class.new(url: "ftp://example.com") }.to raise_error(Kettle::Sponsors::Error)
      expect { described_class.new(base_url: "javascript:alert(1)") }.to raise_error(Kettle::Sponsors::Error)
    end
  end

  describe Kettle::Sponsors::Config do
    it "loads canonical .kettle/sponsors.yml only, detects slug collisions, and resolves project root" do
      Dir.mktmpdir do |dir|
        kettle_dir = File.join(dir, ".kettle")
        FileUtils.mkdir_p(kettle_dir)
        path = File.join(kettle_dir, "sponsors.yml")

        File.write(path, "sponsors:\n  - name: A B\n  - name: a-b\n")
        expect { described_class.load(path) }.to raise_error(Kettle::Sponsors::Error, /collision/)

        # Legacy nested keys are NOT read by Config (must go through Migrator first)
        legacy = File.join(dir, "legacy.yml")
        File.write(legacy, "readme:\n  corporate_sponsors:\n    - name: Ignored\n")
        expect(described_class.load(legacy)).to be_empty

        File.write(path, <<~YAML)
          theme:
            background: "#111111"
            animate: hover
          server:
            url: https://cdn.example.org
            asset_root: sponsors
            path: ../logos
            dir: docs/sponsors
          readme:
            shields_anchor: "#sponsors"
            card_height: 64
            card_width: 220
            local_dir: assets/sponsors
            attribution: false
          sponsors:
            - name: A
              kind: time
        YAML
        loaded = described_class.load_all(path, env: {})
        expect(loaded[:sponsors].map(&:name)).to eq(["A"])
        expect(loaded[:sponsors].first.kind).to eq("time")
        expect(loaded[:theme].background).to eq("#111111")
        expect(loaded[:theme].animate).to eq("hover")
        expect(loaded[:server].base_url).to eq("https://cdn.example.org/sponsors")
        expect(loaded[:server].path).to eq("../logos")
        expect(loaded[:server].dir).to eq("docs/sponsors")
        expect(loaded[:readme]).to eq(anchor: "#sponsors", card_height: 64, card_width: 220, local_dir: "assets/sponsors", attribution: false)
        expect(described_class.project_root_for(path)).to eq(dir)
        expect(described_class.project_root_for(legacy)).to eq(dir)
        expect(described_class.load(File.join(dir, "missing.yml"))).to be_empty
        expect(described_class.load_theme(File.join(dir, "missing.yml")).background).to eq("#0d1117")
        expect(described_class.load_server(File.join(dir, "missing.yml"), env: {}).base_url).to eq(Kettle::Sponsors::CENTRAL_BASE)
      end
    end
  end

  describe Kettle::Sponsors::Migrator do
    it "migrates legacy kettle-jem.yml sponsor keys to .kettle/sponsors.yml and prunes them while preserving comments" do
      Dir.mktmpdir do |dir|
        sm_dir = File.join(dir, ".structuredmerge")
        FileUtils.mkdir_p(sm_dir)
        legacy_path = File.join(sm_dir, "kettle-jem.yml")
        target_path = File.join(dir, Kettle::Sponsors::CONFIG_PATH)

        File.write(legacy_path, <<~YAML)
          # Top comment preserved
          readme:
            top_logos: org
            # Keep this comment
            corporate_sponsors:
              - name: Acme Corp
                url: https://acme.example
                img_src: docs/images/acme.svg
                kind: compute
                since: 2026-01-15
            sponsor_theme:
              background: "#14211f"
              coin_metal: silver
            sponsor_server:
              url: https://logos.example.org
              asset_root: sponsors
              clone_path: ../logos
              output_dir: docs/sponsors
            sponsor_badges:
              shields_anchor: "#sponsors"
              card_height: 64
            # Badge comment preserved
            badges:
              fossa: false
          licenses:
            - MIT
        YAML

        result = described_class.migrate!(project_root: dir)
        expect(result[:migrated]).to be(true)
        expect(result[:deleted_source]).to be(false)
        expect(File.file?(target_path)).to be(true)

        loaded = Kettle::Sponsors::Config.load_all(target_path, env: {})
        expect(loaded[:sponsors].map(&:name)).to eq(["Acme Corp"])
        expect(loaded[:sponsors].first.href).to eq("https://acme.example")
        expect(loaded[:sponsors].first.logo).to eq("docs/images/acme.svg")
        expect(loaded[:sponsors].first.kind).to eq("compute")
        expect(loaded[:theme].background).to eq("#14211f")
        expect(loaded[:theme].coin_metal).to eq("silver")
        expect(loaded[:server].base_url).to eq("https://logos.example.org/sponsors")
        expect(loaded[:server].path).to eq("../logos")
        expect(loaded[:server].dir).to eq("docs/sponsors")
        expect(loaded[:readme]).to eq(anchor: "#sponsors", card_height: 64)

        remaining_text = File.read(legacy_path)
        expect(remaining_text).to include("# Top comment preserved", "# Badge comment preserved", "top_logos: org", "fossa: false", "- MIT")
        expect(remaining_text).not_to include("corporate_sponsors", "sponsor_theme", "sponsor_server", "sponsor_badges")
        remaining_yaml = YAML.safe_load(remaining_text, permitted_classes: [Date], aliases: true)
        expect(remaining_yaml.dig("readme", "top_logos")).to eq("org")
        expect(remaining_yaml.dig("readme", "badges", "fossa")).to be(false)
        expect(remaining_yaml["licenses"]).to eq(["MIT"])

        # Second run is a deterministic no-op
        expect(described_class.migrate!(project_root: dir)[:migrated]).to be(false)
      end
    end

    it "merges with existing .kettle/sponsors.yml (canonical wins) and deletes empty dedicated legacy files" do
      Dir.mktmpdir do |dir|
        target = File.join(dir, Kettle::Sponsors::CONFIG_PATH)
        FileUtils.mkdir_p(File.dirname(target))
        File.write(target, <<~YAML)
          theme:
            coin_metal: gold
          sponsors:
            - name: Acme
              target_href: https://canonical.example
        YAML

        legacy = File.join(dir, "old-sponsors.yml")
        File.write(legacy, <<~YAML)
          sponsorships:
            corporate:
              - name: Acme
                url: https://legacy.example
              - name: Beta
                url: https://beta.example
          sponsor_theme:
            coin_metal: silver
            background: "#222222"
        YAML

        result = described_class.migrate!(project_root: dir, legacy_path: legacy)
        expect(result[:migrated]).to be(true)
        expect(result[:deleted_source]).to be(true)
        expect(File.exist?(legacy)).to be(false)

        loaded = Kettle::Sponsors::Config.load_all(target, env: {})
        expect(loaded[:theme].coin_metal).to eq("gold")
        expect(loaded[:theme].background).to eq("#222222")
        by_slug = loaded[:sponsors].to_h { |s| [s.slug, s] }
        expect(by_slug.keys).to contain_exactly("acme", "beta")
        expect(by_slug["acme"].href).to eq("https://canonical.example")
        expect(by_slug["beta"].href).to eq("https://beta.example")
      end
    end
  end

  describe Kettle::Sponsors::LogoLoader do
    let(:png_bytes) { "\x89PNG\r\n\x1A\nfake-png".b }
    let(:jpg_bytes) { "\xFF\xD8\xFFfake-jpg".b }
    let(:webp_bytes) { "RIFF\x00\x00\x00\x00WEBPfake".b }

    it "passes through data URIs and resolves local files relative to base_dir" do
      expect(described_class.resolve(nil)).to be_nil
      expect(described_class.resolve(svg_logo_data)).to eq(svg_logo_data)

      Dir.mktmpdir do |dir|
        File.binwrite(File.join(dir, "logo.png"), png_bytes)
        File.binwrite(File.join(dir, "logo.jpg"), jpg_bytes)
        File.binwrite(File.join(dir, "logo.webp"), webp_bytes)
        File.write(File.join(dir, "logo.svg"), '<svg xmlns="http://www.w3.org/2000/svg"></svg>')

        expect(described_class.resolve("logo.png", base_dir: dir)).to start_with("data:image/png;base64,")
        expect(described_class.resolve("logo.jpg", base_dir: dir)).to start_with("data:image/jpeg;base64,")
        expect(described_class.resolve("logo.webp", base_dir: dir)).to start_with("data:image/webp;base64,")
        expect(described_class.resolve("logo.svg", base_dir: dir)).to start_with("data:image/svg+xml;base64,")
        expect(described_class.resolve("missing.png", base_dir: dir)).to be_nil
      end
    end

    it "skips remote URLs offline, and fetches and caches them when fetch: true" do
      url = "https://example.com/brand.png"
      expect(described_class.resolve(url, fetch: false)).to be_nil

      Dir.mktmpdir do |cache|
        calls = 0
        fetcher = lambda do |_u|
          calls += 1
          [png_bytes, "image/png"]
        end

        first = described_class.resolve(url, fetch: true, cache_dir: cache, http: fetcher)
        second = described_class.resolve(url, fetch: true, cache_dir: cache, http: fetcher)
        refreshed = described_class.resolve(url, fetch: true, cache_dir: cache, refresh: true, http: fetcher)

        expect(first).to start_with("data:image/png;base64,")
        expect(second).to eq(first)
        expect(refreshed).to eq(first)
        expect(calls).to eq(2)
      end
    end

    it "returns nil when remote fetch fails" do
      allow(Net::HTTP).to receive(:start).and_raise(SocketError)
      expect(described_class.resolve("https://example.com/fail.png", fetch: true)).to be_nil
    end

    it "detects dimensions and aspect ratios for PNG, JPEG, WebP, and SVG data URIs" do
      wide_svg = "data:image/svg+xml;base64,#{['<svg viewBox="0 0 228 53" xmlns="http://www.w3.org/2000/svg"></svg>'].pack("m0")}"
      wh_svg = "data:image/svg+xml;base64,#{['<svg width="160" height="40" xmlns="http://www.w3.org/2000/svg"></svg>'].pack("m0")}"
      real_png = "\x89PNG\r\n\x1A\n\x00\x00\x00\rIHDR".b + [200, 100].pack("NN")
      png_uri = described_class.encode_data_uri(real_png, "image/png")
      real_jpg = "\xFF\xD8\xFF\xE0\x00\x04\x00\x00\xFF\xC0\x00\x0B\x08".b + [80, 160].pack("nn") + "\x01".b
      jpg_uri = described_class.encode_data_uri(real_jpg, "image/jpeg")
      vp8x = "RIFF\x1E\x00\x00\x00WEBPVP8X\x0A\x00\x00\x00\x00\x00\x00\x00".b + [199, 0, 0, 99, 0, 0].pack("C6")
      vp8x_uri = described_class.encode_data_uri(vp8x, "image/webp")
      vp8l_bits = (199 & 0x3FFF) | ((99 & 0x3FFF) << 14)
      vp8l = "RIFF\x1E\x00\x00\x00WEBPVP8L\x0A\x00\x00\x00\x2F".b + [vp8l_bits].pack("V") + "\x00\x00\x00\x00\x00".b
      vp8l_uri = described_class.encode_data_uri(vp8l, "image/webp")
      vp8 = "RIFF\x1E\x00\x00\x00WEBPVP8 \x0A\x00\x00\x00\x00\x00\x00\x00\x00\x00".b + [120, 60].pack("vv")
      vp8_uri = described_class.encode_data_uri(vp8, "image/webp")

      expect(described_class.dimensions(wide_svg)).to eq([228.0, 53.0])
      expect(described_class.aspect_ratio(wide_svg)).to be_within(0.05).of(4.3)
      expect(described_class.dimensions(wh_svg)).to eq([160.0, 40.0])
      expect(described_class.dimensions(png_uri)).to eq([200.0, 100.0])
      expect(described_class.dimensions(jpg_uri)).to eq([160.0, 80.0])
      expect(described_class.dimensions(vp8x_uri)).to eq([200.0, 100.0])
      expect(described_class.dimensions(vp8l_uri)).to eq([200.0, 100.0])
      expect(described_class.dimensions(vp8_uri)).to eq([120.0, 60.0])
      expect(described_class.aspect_ratio(nil)).to eq(1.0)
    end
  end

  describe Kettle::Sponsors::FontSubsetter do
    it "subsets via pyftsubset to only unique characters and embeds @font-face" do
      Dir.mktmpdir do |dir|
        font = File.join(dir, "Custom-Sans.ttf")
        File.binwrite(font, "FULL-FONT-BYTES")

        invoked = []
        fake_runner = lambda do |argv|
          invoked << argv
          out_arg = argv.find { |a| a.start_with?("--output-file=") }
          File.binwrite(out_arg.delete_prefix("--output-file="), "SUBSET-WOFF2")
          ["", "", true]
        end

        result = described_class.css_for(font_file: font, text: "Acme Acme!", runner: fake_runner)
        expect(result[:subsetted]).to be(true)
        expect(result[:family]).to eq("Custom-Sans")
        expect(result[:chars]).to eq(" !Acem")
        expect(invoked.first).to include("--text= !Acem", "--flavor=woff2")
        expect(result[:css]).to include("font-family:'Custom-Sans'", "data:font/woff2;base64,", "format('woff2')")
      end
    end

    it "falls back to raw subset then full font when pyftsubset is unavailable" do
      Dir.mktmpdir do |dir|
        font = File.join(dir, "my.ttf")
        File.binwrite(font, "RAW-TTF")

        no_tool = ->(_argv) { raise Errno::ENOENT }
        fallback = described_class.css_for(font_file: font, text: "Hi", runner: no_tool)
        expect(fallback[:subsetted]).to be(false)
        expect(fallback[:css]).to include("data:font/ttf;base64,", "format('truetype')")

        raw_only = lambda do |argv|
          next ["", "no brotli", false] if argv.include?("--flavor=woff2")

          out_arg = argv.find { |a| a.start_with?("--output-file=") }
          File.binwrite(out_arg.delete_prefix("--output-file="), "SUBSET-TTF")
          ["", "", true]
        end
        raw_sub = described_class.css_for(font_file: font, text: "Hi", runner: raw_only)
        expect(raw_sub[:subsetted]).to be(true)
        expect(raw_sub[:css]).to include("data:font/ttf;base64,")
      end
    end

    it "raises on missing or unsupported font files" do
      expect { described_class.css_for(font_file: "/no/such/font.ttf", text: "A") }.to raise_error(Kettle::Sponsors::Error, /not found/)
      Dir.mktmpdir do |dir|
        bad = File.join(dir, "font.txt")
        File.write(bad, "x")
        expect { described_class.css_for(font_file: bad, text: "A") }.to raise_error(Kettle::Sponsors::Error, /unsupported/)
      end
    end
  end

  describe Kettle::Sponsors::BadgeRenderer do
    it "is deterministic, escapes text, embeds logo, and uses hybrid desktop/phone layout" do
      a = described_class.svg(expired)
      expect(a).to eq(described_class.svg(expired))
      expect(a).to include("Old &amp; Co", "Financial · sponsor", "prefers-reduced-motion:reduce")

      desktop = described_class.svg(gh, variant: :desktop)
      phone = described_class.svg(gh, variant: :phone)
      expect(desktop).to include("Compute · since 2026-08", svg_logo_data)
      expect(phone).not_to include("Compute ·")
      expect(phone).to include("since 2026-08", svg_logo_data)
    end

    it "renders animations for every kind in hover and always modes, and static in none mode" do
      %w[financial compute time services].each do |kind|
        sp = Kettle::Sponsors::Sponsor.from_h("name" => "S #{kind}", "kind" => kind, "description" => "Desc")
        none_svg = described_class.svg(sp, theme: Kettle::Sponsors::Theme.new(animate: "none"))
        hover_svg = described_class.svg(sp, theme: Kettle::Sponsors::Theme.new(animate: "hover"))
        always_svg = described_class.svg(sp, theme: Kettle::Sponsors::Theme.new(animate: "always"))
        expect(none_svg).not_to include("prefers-reduced-motion:reduce")
        expect(hover_svg).to include("svg:hover", "prefers-reduced-motion:reduce")
        expect(always_svg).not_to include("svg:hover")
        expect(always_svg).to include("prefers-reduced-motion:reduce")
      end

      silver_svg = described_class.svg(
        expired,
        theme: Kettle::Sponsors::Theme.new(animate: "always", coin_metal: "silver")
      )
      expect(silver_svg).to include("#d0d7de", "ks-coin-face")
    end

    it "delegates :shield variant to ShieldRenderer and rejects unknown variants" do
      shield = described_class.svg(gh, variant: :shield)
      expect(shield).to include("compute", "GitHub")
      expect { described_class.svg(gh, variant: :unknown) }.to raise_error(ArgumentError)
    end

    it "widens logo tiles for wide wordmarks and wraps descriptions for fixed card dimensions" do
      wide_logo = "data:image/svg+xml;base64,#{['<svg viewBox="0 0 228 53" xmlns="http://www.w3.org/2000/svg"></svg>'].pack("m0")}"
      sp = Kettle::Sponsors::Sponsor.from_h(
        "name" => "Sonar (Tidelift)",
        "description" => "pays for oauth, oauth2, snaky_hash, version_gem and many more gems in the Ruby ecosystem",
        "since" => "2026-08",
        "logo" => wide_logo
      )
      grid_theme = Kettle::Sponsors::Theme.new(card_width: 432, card_height: 78, phone_width: 386)

      desktop = described_class.svg(sp, variant: :desktop, theme: grid_theme)
      expect(desktop).to include('width="432" height="78"')
      expect(desktop).to include('width="112" height="44"')
      expect(desktop).to include("…")

      phone = described_class.svg(sp, variant: :phone, theme: grid_theme)
      expect(phone).to include('width="386" height="48"')
      expect(phone).to include('width="67" height="28"')

      shield = described_class.svg(sp, variant: :shield, theme: grid_theme)
      expect(shield).to include('width="36" height="14"')
    end
  end

  describe Kettle::Sponsors::ShieldRenderer do
    it "renders all 5 Shields.io styles offline with embedded logos" do
      Kettle::Sponsors::Theme::SHIELD_STYLES.each do |style|
        svg = described_class.svg(gh, style: style)
        expect(svg).to include("<svg", svg_logo_data)
        expected_text = (style == "for-the-badge") ? "GITHUB" : "GitHub"
        expect(svg).to include(expected_text)
      end
      expect { described_class.svg(gh, style: "invalid") }.to raise_error(Kettle::Sponsors::Error)
    end
  end

  describe Kettle::Sponsors::Markup do
    it "omits width by default, supports optional height/width, and separates cards with a space" do
      html = described_class.badges([gh, expired], today: today)
      expect(html).to start_with('<a href="https://github.com"><picture>')
      expect(html).to include("https://logos.galtzo.com/assets/images/sponsors/phone/github.svg")
      expect(html).not_to include("width=")
      expect(html).not_to include("height=")
      expect(html).not_to include("old-co")

      sized = described_class.badges([gh], height: 64, width: "25%", today: today)
      expect(sized).to include('width="25%" height="64" align="top"')
    end

    it "uses the local directory for local sponsors and supports individual or group-anchored shield parades" do
      local = Kettle::Sponsors::Sponsor.from_h("name" => "Loc", "target_href" => "https://l.example", "badge" => "local", "kind" => "services")
      unlinked = Kettle::Sponsors::Sponsor.from_h("name" => "Bare", "badge" => "local")
      expect(described_class.badges([local, unlinked], today: today)).to include("</a> <picture>")

      parade = described_class.shields([local, unlinked, expired], today: today)
      expect(parade).to include('<a href="https://l.example"><img src="docs/assets/images/sponsors/shield/loc.svg" alt="services: Loc"></a>')
      expect(parade).to include('<img src="docs/assets/images/sponsors/shield/bare.svg" alt="sponsor: Bare">')
      expect(parade).not_to include("old-co")

      anchored = described_class.shields([local, unlinked, expired], anchor: "#corporate-sponsorship", today: today)
      expect(anchored).to eq(
        '<a href="#corporate-sponsorship"><img src="docs/assets/images/sponsors/shield/loc.svg" alt="services: Loc"></a> ' \
        '<a href="#corporate-sponsorship"><img src="docs/assets/images/sponsors/shield/bare.svg" alt="sponsor: Bare"></a>'
      )
      expect(described_class.shields([expired], anchor: "#corporate-sponsorship", today: today)).to eq("")
      expect { described_class.shields([local], anchor: "javascript:alert(1)", today: today) }.to raise_error(Kettle::Sponsors::Error)
    end
  end

  describe Kettle::Sponsors::ReadmeUpdater do
    let(:readme_template) do
      <<~MD
        # Demo

        <!-- kettle-sponsors:shields:start -->
        <!-- kettle-sponsors:shields:end -->

        ## Synopsis

        Keep this prose intact.

        ### Corporate Sponsorship

        <!-- kettle-sponsors:cards:start -->
        <!-- kettle-sponsors:cards:end -->

        Become a sponsor!
      MD
    end

    it "injects group-anchored shields and responsive cards into AST comment slots idempotently" do
      server = Kettle::Sponsors::BadgeServer.new(url: "https://cdn.example.org", asset_root: "sponsors")
      updated = described_class.update_content(
        readme_template,
        sponsors: [gh, expired],
        server: server,
        card_height: 64,
        today: today
      )
      expect(updated).to include(
        "<!-- kettle-sponsors:shields:start -->\n" \
        '<a href="#corporate-sponsorship"><img src="https://cdn.example.org/sponsors/shield/github.svg" alt="compute: GitHub"></a>' \
        "\n<!-- kettle-sponsors:shields:end -->"
      )
      expect(updated).to include(
        "<!-- kettle-sponsors:cards:start -->\n" \
        '<a href="https://github.com"><picture><source media="(max-width: 600px)" srcset="https://cdn.example.org/sponsors/phone/github.svg">' \
        '<img src="https://cdn.example.org/sponsors/github.svg" height="64" align="top" alt="Sponsor: GitHub - Copilot Max"></picture></a>' \
        "\n\n#{described_class::ATTRIBUTION_MARKUP}" \
        "\n<!-- kettle-sponsors:cards:end -->"
      )
      expect(updated).to include("Keep this prose intact.", "Become a sponsor!")

      # attribution: false omits the blurb cleanly
      without_attribution = described_class.update_content(
        updated,
        sponsors: [gh, expired],
        server: server,
        card_height: 64,
        attribution: false,
        today: today
      )
      expect(without_attribution).not_to include("kettle-sponsors](https://github.com/kettle-dev/kettle-sponsors)")
      expect(without_attribution).to include(
        "<!-- kettle-sponsors:cards:start -->\n" \
        '<a href="https://github.com"><picture><source media="(max-width: 600px)" srcset="https://cdn.example.org/sponsors/phone/github.svg">' \
        '<img src="https://cdn.example.org/sponsors/github.svg" height="64" align="top" alt="Sponsor: GitHub - Copilot Max"></picture></a>' \
        "\n<!-- kettle-sponsors:cards:end -->"
      )

      # Second pass with identical input is a no-op
      second = described_class.update_content(updated, sponsors: [gh, expired], server: server, card_height: 64, today: today)
      expect(second).to eq(updated)

      # Clearing when all sponsors expire leaves empty comment pairs
      cleared = described_class.update_content(updated, sponsors: [expired], server: server, today: today)
      expect(cleared).to eq(readme_template)
    end

    it "updates README files on disk and skips missing or unchanged files" do
      Dir.mktmpdir do |dir|
        readme = File.join(dir, "README.md")
        expect(described_class.update_file(readme, sponsors: [gh], today: today)).to be(false)

        File.write(readme, readme_template)
        expect(described_class.update_file(readme, sponsors: [gh], today: today)).to be(true)
        expect(described_class.update_file(readme, sponsors: [gh], today: today)).to be(false)
      end
    end
  end

  describe Kettle::Sponsors::Renderer do
    it "renders desktop, phone, and shield SVGs once, then no-ops until sponsors or theme change" do
      Dir.mktmpdir do |dir|
        first = described_class.render([gh, expired], out: dir, today: today)
        expect(first.map { |p| File.basename(p) }).to eq(%w[github.svg github.svg github.svg])
        expect(described_class.render([gh, expired], out: dir, today: today)).to be_empty
        expect(described_class.stale?([gh, expired], out: dir, today: today, theme: Kettle::Sponsors::Theme.new(animate: "hover"))).to be(true)
        expect(described_class.stale?([], out: dir, today: today)).to be(true)
        described_class.render([], out: dir, today: today)
        expect(Dir[File.join(dir, "**/*.svg")]).to be_empty
      end
    end
  end

  describe Kettle::Sponsors::Verifier do
    it "checks desktop, phone, and shield URLs for active central sponsors only" do
      local = Kettle::Sponsors::Sponsor.from_h("name" => "Loc", "badge" => "local")
      seen = []
      result = described_class.verify([gh, expired, local], base: "https://cdn.example.org/sponsors/", today: today, http: ->(u) {
        seen << u
        true
      })
      expect(seen).to eq([
        "https://cdn.example.org/sponsors/github.svg",
        "https://cdn.example.org/sponsors/phone/github.svg",
        "https://cdn.example.org/sponsors/shield/github.svg"
      ])
      expect(result.values).to all(be(true))

      no_shields = described_class.verify([gh], include_shields: false, today: today, http: ->(_) { true })
      expect(no_shields.size).to eq(2)
    end

    it "treats network failures as unreachable" do
      allow(Net::HTTP).to receive(:start).and_raise(SocketError)
      expect(described_class.head("https://logos.galtzo.com/x.svg")).to be(false)
    end
  end

  describe Kettle::Sponsors::CLI do
    it "--check exits 1 when stale and 0 when current, and supports theme CLI flags" do
      Dir.mktmpdir do |dir|
        cfg = File.join(dir, "c.yml")
        out = File.join(dir, "out")
        File.write(cfg, "sponsors:\n  - name: GitHub\n    target_href: https://github.com\n    kind: compute\n")
        io = StringIO.new
        args = ["--config", cfg, "--out", out, "--animate", "hover", "--shield-style", "plastic", "--coin-metal", "silver"]
        expect(described_class.new(args + ["--check"], out: io).run).to eq(1)
        expect(described_class.new(args.dup, out: io).run).to eq(0)
        expect(described_class.new(args + ["--check"], out: io).run).to eq(0)
        expect(File.read(File.join(out, "github.svg"))).to include("svg:hover")
        expect(File.read(File.join(out, "shield", "github.svg"))).to include('height="18"')
      end
    end

    it "supports migrate, sync, and readme subcommands and badge-server flags" do
      Dir.mktmpdir do |dir|
        server_dir = File.join(dir, "logos")
        FileUtils.mkdir_p(server_dir)
        kettle_dir = File.join(dir, ".kettle")
        FileUtils.mkdir_p(kettle_dir)
        cfg = File.join(kettle_dir, "sponsors.yml")
        readme = File.join(dir, "README.md")
        File.write(cfg, <<~YAML)
          server:
            url: https://logos.example.org
            asset_root: assets/sponsors
            path: logos
            dir: docs/assets/sponsors
          sponsors:
            - name: GitHub
              target_href: https://github.com
              kind: compute
        YAML
        File.write(readme, <<~MD)
          <!-- kettle-sponsors:shields:start -->
          <!-- kettle-sponsors:shields:end -->
          <!-- kettle-sponsors:cards:start -->
          <!-- kettle-sponsors:cards:end -->
        MD

        io = StringIO.new
        expect(described_class.new(["sync", "--config", cfg], out: io, env: {}).run).to eq(0)
        expect(File.file?(File.join(server_dir, "sponsors.yml"))).to be(true)
        expect(File.file?(File.join(server_dir, "docs/assets/sponsors/github.svg"))).to be(true)
        expect(File.file?(File.join(server_dir, "docs/assets/sponsors/shield/github.svg"))).to be(true)

        expect(described_class.new(["readme", "--config", cfg, "--readme", readme, "--height", "64"], out: io, env: {}).run).to eq(0)
        updated = File.read(readme)
        expect(updated).to include("https://logos.example.org/assets/sponsors/shield/github.svg")
        expect(updated).to include('height="64"')

        legacy = File.join(dir, "legacy-jem.yml")
        migrated_target = File.join(dir, "migrated.yml")
        File.write(legacy, "readme:\n  top_logos: org\n  corporate_sponsors:\n    - name: Legacy\n      url: https://legacy.example\n")
        expect(described_class.new(["migrate", "--from", legacy, "--config", migrated_target], out: io, env: {}).run).to eq(0)
        expect(io.string).to include("migrated legacy sponsor config")
        expect(Kettle::Sponsors::Config.load(migrated_target).map(&:name)).to eq(["Legacy"])
      end
    end

    it "uses readme.local_dir from .kettle/sponsors.yml as default output directory" do
      Dir.mktmpdir do |dir|
        kettle_dir = File.join(dir, ".kettle")
        FileUtils.mkdir_p(kettle_dir)
        cfg = File.join(kettle_dir, "sponsors.yml")
        File.write(cfg, <<~YAML)
          readme:
            local_dir: assets/sponsors/badges
          sponsors:
            - name: SerpApi
              target_href: https://serpapi.com
              since: "2026-08"
              badge: local
        YAML
        io = StringIO.new
        expect(described_class.new(["--config", cfg, "--check"], out: io, env: {}).run).to eq(1)
        expect(described_class.new(["--config", cfg], out: io, env: {}).run).to eq(0)
        expect(described_class.new(["--config", cfg, "--check"], out: io, env: {}).run).to eq(0)
        expect(File.file?(File.join(dir, "assets/sponsors/badges/serpapi.svg"))).to be(true)
      end
    end
  end

  describe Kettle::Sponsors::Plugin do
    it "registers an after-remaining_files hook" do
      registrar = double("registrar")
      expect(registrar).to receive(:after_phase).with(:remaining_files)
      Kettle::Sponsors.register_kettle_jem_plugin(registrar)
    end

    it "migrates legacy config first, renders local sponsors, and updates README badge slots" do
      Dir.mktmpdir do |dir|
        FileUtils.mkdir_p(File.join(dir, ".structuredmerge"))
        legacy_path = File.join(dir, Kettle::Sponsors::LEGACY_CONFIG_PATH)
        File.write(legacy_path, <<~YAML)
          readme:
            top_logos: org
            sponsor_badges:
              card_height: 64
            corporate_sponsors:
              - name: Loc
                url: https://loc.example
                badge: local
              - name: Cen
                target_href: https://cen.example
        YAML
        readme_path = File.join(dir, "README.md")
        File.write(readme_path, <<~MD)
          # Demo

          <!-- kettle-sponsors:shields:start -->
          <!-- kettle-sponsors:shields:end -->

          ### Corporate Sponsorship

          <!-- kettle-sponsors:cards:start -->
          <!-- kettle-sponsors:cards:end -->
        MD

        recorded = []
        helpers = double("helpers")
        allow(helpers).to receive(:record_template_result) { |p, a| recorded << [File.basename(p), a] }
        context = double("context", project_root: dir, helpers: helpers, out: double("out", report_detail: nil, warning: nil))
        described_class.apply(context)

        expect(File.file?(File.join(dir, Kettle::Sponsors::CONFIG_PATH))).to be(true)
        expect(File.read(legacy_path)).not_to include("corporate_sponsors", "sponsor_badges")
        expect(File.read(legacy_path)).to include("top_logos: org")
        expect(recorded.map(&:first)).to eq(%w[sponsors.yml kettle-jem.yml loc.svg loc.svg loc.svg README.md])
        readme = File.read(readme_path)
        expect(readme).to include('<a href="#corporate-sponsorship"><img src="https://logos.galtzo.com/assets/images/sponsors/shield/cen.svg" alt="sponsor: Cen"></a> <a href="#corporate-sponsorship"><img src="docs/assets/images/sponsors/shield/loc.svg" alt="sponsor: Loc"></a>')
        expect(readme).to include('height="64"')
      end
    end
  end

  describe Kettle::Sponsors::Registry do
    def write(path, yaml)
      File.write(path, yaml)
    end

    it "merges by slug (incoming wins), keeps registry-only entries, sorts, and is idempotent" do
      Dir.mktmpdir do |dir|
        from = File.join(dir, "sponsors.yml")
        reg = File.join(dir, "sub", "sponsors.yml")
        write(from, "sponsors:\n  - name: GitHub\n    target_href: https://github.com\n    logo: https://x/y.png\n    kind: compute\n    until: 2027-01-01\n")
        FileUtils.mkdir_p(File.dirname(reg))
        write(reg, "sponsors:\n  - name: Zeta\n    target_href: https://z.example\n  - name: GitHub\n    target_href: https://old.example\n")

        expect(described_class.publish(from: from, registry: reg)).to be(true)
        sponsors = Kettle::Sponsors::Config.load(reg)
        expect(sponsors.map(&:slug)).to eq(%w[github zeta])
        expect(sponsors.first.href).to eq("https://github.com")
        expect(sponsors.first.logo).to eq("https://x/y.png")
        expect(sponsors.first.kind).to eq("compute")
        expect(sponsors.first.until_date).to eq(Date.new(2027, 1, 1))
        expect(File.read(reg)).to include("logo: https://x/y.png")
        expect(File.read(reg)).not_to include("image_src")
        expect(described_class.publish(from: from, registry: reg)).to be(false)
      end
    end

    it "refuses an empty source" do
      Dir.mktmpdir do |dir|
        from = File.join(dir, "e.yml")
        File.write(from, "{}\n")
        expect { described_class.publish(from: from, registry: File.join(dir, "r.yml")) }.to raise_error(Kettle::Sponsors::Error)
      end
    end

    it "is driven by the CLI publish subcommand" do
      Dir.mktmpdir do |dir|
        from = File.join(dir, "f.yml")
        reg = File.join(dir, "r.yml")
        File.write(from, "sponsors:\n  - name: A\n    target_href: https://a.example\n")
        io = StringIO.new
        expect(Kettle::Sponsors::CLI.new(["publish", "--from", from, "--registry", reg], out: io, env: {}).run).to eq(0)
        expect(io.string).to include("registry updated")
        expect(Kettle::Sponsors::CLI.new(["publish"], out: io, env: {}).run).to eq(2)
      end
    end
  end
end
