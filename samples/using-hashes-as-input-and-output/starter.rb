# frozen_string_literal: true

require 'temporalio/client'
require_relative 'workflow'
require_relative 'shared'

# Create client connected to server at the given address
client = Temporalio::Client.connect('localhost:7233', 'default')

input = { 'name' => ARGV[0] || 'Mason', 'language_code' => ARGV[1] || 'fr' }

# Start the workflow
handle = client.start_workflow(
  TranslationWorkflow,
  input,
  id: 'translation-tasks-example',
  task_queue: TASK_QUEUE_NAME
)

puts "Started workflow. Workflow ID: #{handle.id}, RunID #{handle.result_run_id}"

result = handle.result

puts "Result: #{result}"
