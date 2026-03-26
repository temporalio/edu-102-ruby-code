# frozen_string_literal: true

# ABOUTME: Tests for the PizzaOrderWorkflow including success and failure cases.
# Uses mocked activities to test the workflow's error handling for out-of-area deliveries.

require 'minitest/autorun'
require 'temporalio/testing/workflow_environment'
require 'temporalio/worker'
require 'temporalio/activity'
require_relative '../workflow'
require_relative '../activities'
require_relative '../shared'

# Mocked GetDistance activity that returns 30km (outside delivery area)
class GetDistanceMocked < Temporalio::Activity::Definition
  activity_name 'GetDistance'

  def execute(_address)
    { 'kilometers' => 30 }
  end
end

class TestPizzaOrderWorkflow < Minitest::Test
  def test_successful_pizza_order
    Temporalio::Testing::WorkflowEnvironment.start_time_skipping do |env|
      worker = Temporalio::Worker.new(
        client: env.client,
        task_queue: 'test-pizza-order',
        workflows: [PizzaOrderWorkflow],
        activities: [GetDistance, SendBill]
      )

      worker.run do
        order = create_pizza_order_for_test
        result = env.client.execute_workflow(
          PizzaOrderWorkflow,
          order,
          id: 'test-pizza-order-workflow-id',
          task_queue: 'test-pizza-order'
        )

        assert_equal 'XD001', result['order_number']
        assert_equal 'SUCCESS', result['status']
        assert_equal 'P24601', result['confirmation_number']
        assert_equal 2700, result['amount']
        refute_nil result['billing_timestamp']
      end
    end
  end

  def test_failed_pizza_order_outside_delivery_error
    Temporalio::Testing::WorkflowEnvironment.start_local do |env|
      worker = Temporalio::Worker.new(
        client: env.client,
        task_queue: 'test-pizza-order',
        workflows: [PizzaOrderWorkflow],
        activities: [GetDistanceMocked, SendBill]
      )

      worker.run do
        order = create_pizza_order_for_test

        handle = env.client.start_workflow(
          PizzaOrderWorkflow,
          order,
          id: 'test-pizza-order-workflow-id',
          task_queue: 'test-pizza-order'
        )

        error = assert_raises(Temporalio::Error::WorkflowFailedError) { handle.result }
        assert_includes error.cause.message, 'customer lives outside the service area'
      end
    end
  end

  private

  def create_pizza_order_for_test
    order = create_pizza_order
    # Remove the last pizza to get 2 pizzas ($15 + $12 = $27, no discount)
    order['items'] = order['items'][0..1]
    order
  end
end
