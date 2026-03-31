# frozen_string_literal: true

require 'temporalio/workflow'
require_relative 'activities'

class EstimateAgeWorkflow < Temporalio::Workflow::Definition
  def execute(name)
    age_estimate = Temporalio::Workflow.execute_activity(
      RetrieveEstimate,
      name,
      start_to_close_timeout: 5
    )

    "#{name} has an estimated age of #{age_estimate['age']}"
  end
end
