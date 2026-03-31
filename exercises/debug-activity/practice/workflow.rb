# frozen_string_literal: true

require 'temporalio/workflow'
require 'temporalio/error'
require_relative 'activities'

class PizzaOrderWorkflow < Temporalio::Workflow::Definition
  def execute(order)
    Temporalio::Workflow.logger.info('order_pizza workflow invoked')

    address = order['address']

    total_price = 0
    order['items'].each do |pizza|
      total_price += pizza['price']
    end

    distance = Temporalio::Workflow.execute_activity(
      GetDistance,
      address,
      start_to_close_timeout: 5
    )

    if order['is_delivery'] && distance['kilometers'] > 25
      error_message = 'customer lives outside the service area'
      Temporalio::Workflow.logger.error(error_message)
      raise Temporalio::Error::ApplicationError.new(error_message)
    end

    Temporalio::Workflow.logger.info("distance is #{distance['kilometers']}")

    # Use a short timer duration here to simulate the passage of time
    # while avoiding delaying the exercise
    Temporalio::Workflow.sleep(3)

    bill = {
      'customer_id' => order['customer']['customer_id'],
      'order_number' => order['order_number'],
      'description' => 'Pizza order',
      'amount' => total_price
    }

    Temporalio::Workflow.execute_activity(
      SendBill,
      bill,
      start_to_close_timeout: 5,
      retry_policy: Temporalio::RetryPolicy.new(max_interval: 10)
    )
  end
end
