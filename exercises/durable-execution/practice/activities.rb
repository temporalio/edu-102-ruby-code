# frozen_string_literal: true

require 'temporalio/activity'
require 'net/http'
require 'json'
require 'uri'

class TranslateTerm < Temporalio::Activity::Definition
  def execute(input)
    # TODO PART B: Add a logging message using the activity logger at the info level
    # stating that the activity has been invoked. Be sure to include the input.
    # hint: Temporalio::Activity::Context.current.logger.LOG_LEVEL

    base = 'http://localhost:9999/translate'
    url = "#{base}?term=#{URI.encode_www_form_component(input['term'])}&lang=#{input['language_code']}"

    response = Net::HTTP.get_response(URI(url))

    raise response.body unless response.is_a?(Net::HTTPSuccess)

    result = JSON.parse(response.body)
    # TODO PART B: Add a logging message using the activity logger at the debug
    # level stating that the activity completed successfully. Include
    # the term, language_code and result in your message.
    result
  end
end
