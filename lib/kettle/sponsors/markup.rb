# frozen_string_literal: true

require "cgi"

module Kettle
  module Sponsors
    # Builds the linked, responsive badge markup:
    #   <a href><picture><source phone><img desktop></picture></a>
    # Also builds compact single-line Shields.io-style badge parade markup,
    # optionally anchored as a single group to a README section heading.
    module Markup
      module_function

      # @param sponsor [Sponsor]
      # @param base [String] URL or relative path of the directory holding the SVGs
      # @param width [String, Integer, nil] optional HTML width attribute (omitted by default to avoid distorting variable-width SVGs)
      # @param height [String, Integer, nil] optional HTML height attribute for uniform row height
      # @param _options [Hash] forward-compatible options
      # @return [String]
      def badge(sponsor, base:, width: nil, height: nil, **_options)
        base = base.chomp("/")
        alt = CGI.escapeHTML("Sponsor: #{sponsor.name}#{" - #{sponsor.description}" unless sponsor.description.empty?}")
        size_attrs = dimension_attrs(width: width, height: height)
        picture = %(<picture><source media="(max-width: 600px)" srcset="#{base}/phone/#{sponsor.slug}.svg">) +
          %(<img src="#{base}/#{sponsor.slug}.svg"#{size_attrs} align="top" alt="#{alt}"></picture>)
        return picture if sponsor.href.empty?

        %(<a href="#{CGI.escapeHTML(sponsor.href)}">#{picture}</a>)
      end

      # @param sponsors [Array<Sponsor>]
      # @param central_base [String]
      # @param local_base [String]
      # @param width [String, Integer, nil] optional HTML width attribute
      # @param height [String, Integer, nil] optional HTML height attribute for uniform row height
      # @param separator [String] string inserted between badges (default single space)
      # @param today [Date]
      # @param options [Hash] forward-compatible options
      # @return [String]
      def badges(
        sponsors,
        central_base: CENTRAL_BASE,
        local_base: LOCAL_DIR,
        width: nil,
        height: nil,
        separator: " ",
        today: Date.today,
        **options
      )
        sponsors.select { |s| s.active?(today) }.map do |s|
          badge(s, base: s.local? ? local_base : central_base, width: width, height: height, **options)
        end.join(separator)
      end

      # Build a single compact Shields.io-style badge tag for a README badge parade.
      #
      # @param sponsor [Sponsor]
      # @param base [String] URL or relative path holding +shield/<slug>.svg+
      # @param linked [Boolean] whether to wrap the +<img>+ in +sponsor.href+ (default true)
      # @param _options [Hash] forward-compatible options
      # @return [String]
      def shield(sponsor, base:, linked: true, **_options)
        base = base.chomp("/")
        label = sponsor.label || Icons.shield_label(sponsor.kind)
        alt = CGI.escapeHTML("#{label}: #{sponsor.name}")
        img = %(<img src="#{base}/shield/#{sponsor.slug}.svg" alt="#{alt}">)
        return img if !linked || sponsor.href.empty?

        %(<a href="#{CGI.escapeHTML(sponsor.href)}">#{img}</a>)
      end

      # Build a single-line parade of compact Shields-style badges.
      #
      # When +anchor+ is provided (for example +"#corporate-sponsorship"+), all
      # active badges are wrapped in a single +<a href="...">...</a>+ group so
      # clicking any small shield navigates to the lower sponsors section.
      #
      # @param sponsors [Array<Sponsor>]
      # @param central_base [String]
      # @param local_base [String]
      # @param anchor [String, nil] optional shared href/fragment wrapping the whole group
      # @param separator [String] string inserted between shields (default single space)
      # @param today [Date]
      # @param options [Hash] forward-compatible options
      # @return [String]
      def shields(
        sponsors,
        central_base: CENTRAL_BASE,
        local_base: LOCAL_DIR,
        anchor: nil,
        separator: " ",
        today: Date.today,
        **options
      )
        active = sponsors.select { |s| s.active?(today) }
        return "" if active.empty?

        target_anchor = normalize_anchor(anchor)
        linked = target_anchor.nil?
        body = active.map do |s|
          shield(s, base: s.local? ? local_base : central_base, linked: linked, **options)
        end.join(separator)
        return body unless target_anchor

        %(<a href="#{CGI.escapeHTML(target_anchor)}">#{body}</a>)
      end

      def dimension_attrs(width:, height:)
        attrs = []
        w = width.to_s.strip
        h = height.to_s.strip
        attrs << %( width="#{CGI.escapeHTML(w)}") unless w.empty?
        attrs << %( height="#{CGI.escapeHTML(h)}") unless h.empty?
        attrs.join
      end

      def normalize_anchor(value)
        str = value.to_s.strip
        return if str.empty?
        return str if str.start_with?("#") || str.match?(%r{\Ahttps?://}i)

        raise Error, "unsafe shields anchor #{str.inspect} (expected #fragment or http(s):// URL)"
      end
    end
  end
end
