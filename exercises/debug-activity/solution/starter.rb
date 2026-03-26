# frozen_string_literal: true

require 'temporalio/client'
require_relative 'workflow'
require_relative 'shared'

# Create client connected to server at the given address
client = Temporalio::Client.connect('localhost:7233', 'default')

order = create_pizza_order

# Execute a workflow
result = client.execute_workflow(
  PizzaOrderWorkflow,
  order,
  id: "#{WORKFLOW_ID_PREFIX}#{order['order_number']}",
  task_queue: TASK_QUEUE_NAME
)

puts "Result:\n#{result}"
