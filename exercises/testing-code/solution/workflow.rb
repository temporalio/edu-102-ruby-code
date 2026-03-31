# frozen_string_literal: true

require 'temporalio/workflow'
require_relative 'activities'

class TranslationWorkflow < Temporalio::Workflow::Definition
  def execute(input)
    Temporalio::Workflow.logger.info("TranslationWorkflow invoked with #{input}")

    hello_input = { 'term' => 'hello', 'language_code' => input['language_code'] }

    Temporalio::Workflow.logger.info(
      "translate_term Activity invoked. translating hello in #{input['language_code']}"
    )
    hello_result = Temporalio::Workflow.execute_activity(
      TranslateTerm,
      hello_input,
      start_to_close_timeout: 5
    )
    hello_message = "#{hello_result['translation']}, #{input['name']}"

    Temporalio::Workflow.logger.debug('sleeping between translation calls')
    Temporalio::Workflow.sleep(10)

    Temporalio::Workflow.logger.debug(
      "translate_term Activity invoked. translating goodbye in #{input['language_code']}"
    )
    goodbye_input = { 'term' => 'goodbye', 'language_code' => input['language_code'] }
    goodbye_result = Temporalio::Workflow.execute_activity(
      TranslateTerm,
      goodbye_input,
      start_to_close_timeout: 5
    )
    goodbye_message = "#{goodbye_result['translation']}, #{input['name']}"

    { 'hello_message' => hello_message, 'goodbye_message' => goodbye_message }
  end
end
