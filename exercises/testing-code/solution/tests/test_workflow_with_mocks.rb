# frozen_string_literal: true

require 'minitest/autorun'
require 'temporalio/testing/workflow_environment'
require 'temporalio/worker'
require 'temporalio/activity'
require_relative '../workflow'

class TranslateTermMockedFrench < Temporalio::Activity::Definition
  activity_name 'TranslateTerm'

  def execute(input)
    if input['term'] == 'hello'
      { 'translation' => 'Bonjour' }
    else
      { 'translation' => 'Au revoir' }
    end
  end
end

class TestTranslationWorkflowWithMocks < Minitest::Test
  def test_successful_translation
    Temporalio::Testing::WorkflowEnvironment.start_time_skipping do |env|
      worker = Temporalio::Worker.new(
        client: env.client,
        task_queue: 'test-translation-workflow',
        workflows: [TranslationWorkflow],
        activities: [TranslateTermMockedFrench]
      )

      worker.run do
        input = { 'name' => 'Pierre', 'language_code' => 'fr' }
        result = env.client.execute_workflow(
          TranslationWorkflow,
          input,
          id: 'test-translation-workflow-id',
          task_queue: 'test-translation-workflow'
        )

        assert_equal 'Bonjour, Pierre', result['hello_message']
        assert_equal 'Au revoir, Pierre', result['goodbye_message']
      end
    end
  end
end
