# frozen_string_literal: true

require 'temporalio/workflow'
require_relative 'activities'

class TranslationWorkflow < Temporalio::Workflow::Definition
  def execute(input)
    # TODO PART A: Add a log message using the workflow logger at the info level
    # stating that the Workflow has started and the input that was passed in
    # hint: Temporalio::Workflow.logger.LOG_LEVEL

    hello_input = { 'term' => 'hello', 'language_code' => input['language_code'] }

    # TODO PART A: Add a log message using the workflow logger at the debug level
    # stating that the Activity has been invoked. Include the term and
    # language code.
    hello_result = Temporalio::Workflow.execute_activity(
      TranslateTerm,
      hello_input,
      start_to_close_timeout: 5
    )
    hello_message = "#{hello_result['translation']}, #{input['name']}"

    # TODO PART D: Add a log message using the workflow logger stating that the
    # Workflow is sleeping between translation calls

    # TODO PART D: Add a Timer that sleeps for 10 seconds
    # hint: Temporalio::Workflow.sleep(10)

    # TODO PART A: Add a log message using the workflow logger at the debug level
    # stating that the Activity has been invoked. Include the term and language code.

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
