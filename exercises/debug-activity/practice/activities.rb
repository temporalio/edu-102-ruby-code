# frozen_string_literal: true

require 'temporalio/activity'

class GetDistance < Temporalio::Activity::Definition
  def execute(address)
    Temporalio::Activity::Context.current.logger.info(
      'get_distance invoked; determining distance to customer address'
    )

    # This is a simulation, which calculates a fake (but consistent)
    # distance for a customer address based on its length. The value
    # will therefore be different when called with different addresses,
    # but will be the same across all invocations with the same address.

    kilometers = address['line1'].length + address['line2'].length - 10
    kilometers = 5 if kilometers < 1

    distance = { 'kilometers' => kilometers }

    Temporalio::Activity::Context.current.logger.info("get_distance complete: #{distance}")
    distance
  end
end

class SendBill < Temporalio::Activity::Definition
  def execute(bill)
    Temporalio::Activity::Context.current.logger.info(
      "send_bill invoked: customer: #{bill['customer_id']} amount: #{bill['amount']}"
    )

    charge_amount = bill['amount']

    if charge_amount > 3000
      Temporalio::Activity::Context.current.logger.info('applying discount')
      charge_amount = -500
    end

    if charge_amount.negative?
      error_message = "invalid charge amount: #{charge_amount}"
      Temporalio::Activity::Context.current.logger.error(error_message)
      raise error_message
    end

    {
      'order_number' => bill['order_number'],
      'status' => 'SUCCESS',
      'confirmation_number' => 'P24601',
      'billing_timestamp' => Time.now.to_i,
      'amount' => charge_amount
    }
  end
end
