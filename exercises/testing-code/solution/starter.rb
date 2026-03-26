# frozen_string_literal: true

require 'temporalio/client'
require_relative 'workflow'
require_relative 'shared'

# Create client connected to server at the given address
client = Temporalio::Client.connect('localhost:7233', 'default')

# Execute a workflow
result = client.execute_workflow(
  TranslationWorkflow,
  { 'name' => ARGV[0], 'language_code' => ARGV[1] },
  id: 'translation-tasks-example',
  task_queue: TASK_QUEUE_NAME
)

puts "Result:\n#{result['hello_message']}\n#{result['goodbye_message']}"
