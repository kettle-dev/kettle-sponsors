# frozen_string_literal: true

require "ast/crispr"
require "ast/crispr/markdown/markly"

module Kettle
  module Sponsors
    # Injects sponsor badge markup into AST-addressable HTML comment slots in a
    # Markdown file (such as +README.md+), leaving all headings and surrounding
    # copy untouched.
    #
    # Supported slots:
    # - +<!-- kettle-sponsors:shields:start -->+ .. +<!-- kettle-sponsors:shields:end -->+
    #   (compact small shields, anchored as a group to +anchor+ by default)
    # - +<!-- kettle-sponsors:cards:start -->+ .. +<!-- kettle-sponsors:cards:end -->+
    #   (responsive desktop/phone animated sponsor cards)
    #
    # Uses +Ast::Crispr::Replace+ with +Ast::Crispr::Markdown::Markly+ when
    # available (inside +kettle-jem+), and falls back to exact marker-line
    # replacement for standalone non-+kettle-jem+ usage.
    module ReadmeUpdater
      SHIELDS_SLOT = "kettle-sponsors:shields"
      CARDS_SLOT = "kettle-sponsors:cards"
      DEFAULT_ANCHOR = "#corporate-sponsorship"
      ATTRIBUTION_MARKUP = "<sub>Create sponsorship badges for your project with [kettle-sponsors](https://github.com/kettle-dev/kettle-sponsors).</sub>"

      module_function

      # Return updated Markdown content with sponsor badge slots populated.
      #
      # @param content [String] existing Markdown content
      # @param sponsors [Array<Sponsor>]
      # @param server [BadgeServer] central badge-server configuration
      # @param central_base [String, nil] explicit central base URL override
      # @param local_base [String] relative path for locally-rendered badges
      # @param anchor [String, false, nil] group anchor for top shields (+false+ or +nil+ uses per-sponsor links)
      # @param card_width [String, Integer, nil] optional HTML width attribute for cards
      # @param card_height [String, Integer, nil] optional HTML height attribute for cards
      # @param attribution [Boolean] append kettle-sponsors attribution blurb after cards (default +true+)
      # @param today [Date]
      # @param source_label [String] label passed to AST CRISPR diagnostics
      # @param _options [Hash] forward-compatible options
      # @return [String]
      def update_content(
        content,
        sponsors:,
        server: BadgeServer.new,
        central_base: nil,
        local_base: LOCAL_DIR,
        anchor: DEFAULT_ANCHOR,
        card_width: nil,
        card_height: nil,
        attribution: true,
        today: Date.today,
        source_label: "README.md",
        **_options
      )
        central = (central_base || server.base_url).to_s
        effective_anchor = (anchor == false) ? nil : anchor

        shields_html = Markup.shields(
          sponsors,
          central_base: central,
          local_base: local_base,
          anchor: effective_anchor,
          today: today
        )
        cards_html = Markup.badges(
          sponsors,
          central_base: central,
          local_base: local_base,
          width: card_width,
          height: card_height,
          today: today
        )
        cards_html = "#{cards_html}\n\n#{ATTRIBUTION_MARKUP}" if attribution && !cards_html.empty?

        updated = replace_slot(content.to_s, SHIELDS_SLOT, shields_html, source_label: source_label)
        replace_slot(updated, CARDS_SLOT, cards_html, source_label: source_label)
      end

      # Update sponsor badge slots in +path+ on disk if any slot content changes.
      #
      # @param path [String] path to README.md
      # @param options [Hash] forwarded to {.update_content}
      # @return [Boolean] true when the file was modified
      def update_file(path, **options)
        return false unless File.file?(path)

        existing = File.read(path)
        updated = update_content(existing, source_label: File.basename(path), **options)
        return false if updated == existing

        File.write(path, updated)
        true
      end

      def replace_slot(content, slot, body, source_label: "README.md")
        start_text = "#{slot}:start"
        end_text = "#{slot}:end"
        replacement = format_slot(start_text, end_text, body)
        replace_with_ast_crispr(content, start_text, end_text, replacement, source_label: source_label)
      end

      def format_slot(start_text, end_text, body)
        open_comment = "<!-- #{start_text} -->"
        close_comment = "<!-- #{end_text} -->"
        trimmed = body.to_s.strip
        return "#{open_comment}\n#{close_comment}\n" if trimmed.empty?

        "#{open_comment}\n#{trimmed}\n#{close_comment}\n"
      end

      def replace_with_ast_crispr(content, start_text, end_text, replacement, source_label:)
        actor = Ast::Crispr::Replace.call(
          content: content,
          target: Ast::Crispr::Markdown::Markly::Selectors.html_comment_block(
            start_text: start_text,
            end_text: end_text,
            span: :outermost,
            include_trailing_gap: false,
            limit: {none_or_one: true}
          ),
          replacement: replacement,
          source_label: source_label
        )
        actor.match_count.positive? ? actor.updated_content : content
      end

      def replace_with_markers(content, start_text, end_text, replacement)
        open_line = "<!-- #{start_text} -->"
        close_line = "<!-- #{end_text} -->"
        lines = content.lines
        start_idx = lines.index { |line| line.strip == open_line }
        return content unless start_idx

        end_idx = lines.rindex { |line| line.strip == close_line }
        return content unless end_idx && end_idx >= start_idx

        trailing_newline = lines[end_idx].end_with?("\n")
        block = trailing_newline ? replacement : replacement.chomp
        (lines[0...start_idx] + [block] + lines[(end_idx + 1)..]).join
      end
    end
  end
end
