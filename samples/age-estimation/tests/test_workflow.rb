# frozen_string_literal: true

require 'minitest/autorun'
require 'temporalio/testing/workflow_environment'
require 'temporalio/worker'
require_relative '../workflow'
require_relative '../activities'

class TestEstimateAgeWorkflow < Minitest::Test
  def test_successful_age_estimation
    Temporalio::Testing::WorkflowEnvironment.start_time_skipping do |env|
      worker = Temporalio::Worker.new(
        client: env.client,
        task_queue: 'age-estimation-workflow',
        workflows: [EstimateAgeWorkflow],
        activities: [RetrieveEstimate]
      )

      worker.run do
        input = 'Mason'
        result = env.client.execute_workflow(
          EstimateAgeWorkflow,
          input,
          id: 'test-age-estimation-workflow-mason',
          task_queue: 'age-estimation-workflow'
        )
        assert_equal "#{input} has an estimated age of 40", result
      end
    end
  end
end
