# frozen_string_literal: true

require 'minitest/autorun'
require 'temporalio/testing/workflow_environment'
require 'temporalio/worker'
require_relative '../workflow'
require_relative '../activities'

class TestTranslationWorkflow < Minitest::Test
  def test_successful_translation
    Temporalio::Testing::WorkflowEnvironment.start_time_skipping do |env|
      worker = Temporalio::Worker.new(
        client: env.client,
        task_queue: 'test-translation-workflow',
        workflows: [TranslationWorkflow],
        activities: [TranslateTerm]
      )

      worker.run do
        input = { 'name' => 'Pierre', 'language_code' => 'fr' }
        result = env.client.execute_workflow(
          TranslationWorkflow,
          input,
          id: 'test-translation-workflow-id',
          task_queue: 'test-translation-workflow'
        )

        # TODO add assertions here
      end
    end
  end
end
