# frozen_string_literal: true

require 'temporalio/client'
require_relative 'workflow'
require_relative 'shared'

# Create client connected to server at the given address
client = Temporalio::Client.connect('localhost:7233', 'default')

name = ARGV[0] || 'Mason'

# Start the workflow
handle = client.start_workflow(
  EstimateAgeWorkflow,
  name,
  id: WORKFLOW_ID,
  task_queue: TASK_QUEUE_NAME
)

puts "Started workflow. Workflow ID: #{handle.id}, RunID #{handle.result_run_id}"

result = handle.result

puts "Result: #{result}"
