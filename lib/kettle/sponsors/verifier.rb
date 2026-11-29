# frozen_string_literal: true

require "net/http"
require "uri"

module Kettle
  module Sponsors
    # Opt-in check that central badges exist. Never runs during templating.
    module Verifier
      module_function

      # @param sponsors [Array<Sponsor>]
      # @param base [String] base URL of central badge host
      # @param today [Date]
      # @param include_shields [Boolean] whether to also HEAD-check +shield/<slug>.svg+ (default true)
      # @param http [#call] callable returning Boolean for a URL
      # @param _options [Hash] forward-compatible options
      # @return [Hash{String=>Boolean}] central URL => reachable
      def verify(sponsors, base: CENTRAL_BASE, today: Date.today, include_shields: true, http: method(:head), **_options)
        root = base.to_s.chomp("/")
        sponsors.select { |s| s.active?(today) && !s.local? }.each_with_object({}) do |s, result|
          urls = %W[#{root}/#{s.slug}.svg #{root}/phone/#{s.slug}.svg]
          urls << "#{root}/shield/#{s.slug}.svg" if include_shields
          urls.each { |url| result[url] = http.call(url) }
        end
      end

      def head(url)
        uri = URI(url)
        Net::HTTP.start(uri.host, uri.port, use_ssl: true, open_timeout: 5, read_timeout: 5) do |h|
          h.head(uri.path).is_a?(Net::HTTPSuccess)
        end
      rescue SystemCallError, Net::OpenTimeout, Net::ReadTimeout, SocketError
        false
      end
    end
  end
end
