# frozen_string_literal: true

require 'logger'
require 'temporalio/client'
require 'temporalio/worker'
require_relative 'workflow'
require_relative 'activities'
require_relative 'shared'

# Configure logging
logger = Logger.new($stdout)
logger.level = Logger::INFO

# Create a Temporal client
client = Temporalio::Client.connect(
  'localhost:7233',
  'default',
  logger: logger
)

# Create worker with the workflow and activities
worker = Temporalio::Worker.new(
  client: client,
  task_queue: TASK_QUEUE_NAME,
  workflows: [PizzaOrderWorkflow],
  activities: [GetDistance, SendBill]
)

# Run the worker until SIGINT
logger.info('Starting the worker...')
worker.run(shutdown_signals: ['SIGINT'])
