# frozen_string_literal: true

require 'net/http'
require 'uri'
require 'json'
require 'temporalio/activity'

class TranslateTerm < Temporalio::Activity::Definition
  def execute(input)
    Temporalio::Activity::Context.current.logger.info('translate_term Activity invoked')

    base = 'http://localhost:9999/translate'
    url = URI("#{base}?term=#{URI.encode_www_form_component(input['term'])}&lang=#{input['language_code']}")

    response = Net::HTTP.get_response(url)
    response.value # raises if not successful

    JSON.parse(response.body)
  end
end
