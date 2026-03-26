# frozen_string_literal: true

require 'temporalio/activity'
require 'net/http'
require 'json'
require 'uri'

class TranslateTerm < Temporalio::Activity::Definition
  def execute(input)
    Temporalio::Activity::Context.current.logger.info("translate_term Activity invoked with input: #{input}")

    base = 'http://localhost:9999/translate'
    url = "#{base}?term=#{URI.encode_www_form_component(input['term'])}&lang=#{input['language_code']}"

    response = Net::HTTP.get_response(URI(url))

    raise response.body unless response.is_a?(Net::HTTPSuccess)

    result = JSON.parse(response.body)
    Temporalio::Activity::Context.current.logger.debug(
      "translate_term completed successfully with the result: #{input['term']} was translated to #{input['language_code']}: #{result['translation']}"
    )
    result
  end
end
