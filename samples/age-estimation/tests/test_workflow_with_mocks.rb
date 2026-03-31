# frozen_string_literal: true

require 'minitest/autorun'
require 'temporalio/testing/workflow_environment'
require 'temporalio/worker'
require 'temporalio/activity'
require_relative '../workflow'

class RetrieveEstimateMocked < Temporalio::Activity::Definition
  activity_name 'RetrieveEstimate'

  def execute(name)
    if name == 'Stanislav'
      { 'name' => 'Stanislav', 'count' => 8928, 'age' => 21 }
    else
      { 'name' => 'Mason', 'count' => 1487, 'age' => 40 }
    end
  end
end

class TestEstimateAgeWorkflowWithMocks < Minitest::Test
  def test_successful_age_estimation
    Temporalio::Testing::WorkflowEnvironment.start_time_skipping do |env|
      worker = Temporalio::Worker.new(
        client: env.client,
        task_queue: 'age-estimation-workflow',
        workflows: [EstimateAgeWorkflow],
        activities: [RetrieveEstimateMocked]
      )

      worker.run do
        input = 'Stanislav'
        result = env.client.execute_workflow(
          EstimateAgeWorkflow,
          input,
          id: 'test-age-estimation-workflow-stanislav',
          task_queue: 'age-estimation-workflow'
        )
        assert_equal "#{input} has an estimated age of 21", result
      end
    end
  end
end
