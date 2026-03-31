# frozen_string_literal: true

# ABOUTME: Activity that retrieves age estimates from the Agify.io API.
# Makes HTTPS requests and returns the parsed JSON response.

require 'net/http'
require 'uri'
require 'json'
require 'openssl'
require 'temporalio/activity'

class RetrieveEstimate < Temporalio::Activity::Definition
  def execute(name)
    Temporalio::Activity::Context.current.logger.info("retrieve_estimate Activity invoked with name: #{name}")

    uri = URI("https://api.agify.io/?name=#{URI.encode_www_form_component(name)}")

    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true

    # Configure SSL cert store to work with various OpenSSL configurations.
    # Some versions (like OpenSSL 3.6+ on macOS with Homebrew) have CRL checking
    # enabled by default which can fail when CRL endpoints are unavailable.
    http.cert_store = OpenSSL::X509::Store.new
    http.cert_store.set_default_paths

    response = http.get(uri.request_uri)
    response.value # raises if not successful

    JSON.parse(response.body)
  end
end
