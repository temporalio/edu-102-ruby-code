# frozen_string_literal: true

require 'minitest/autorun'
require 'temporalio/testing/activity_environment'
require_relative '../activities'

class TestGetDistanceActivity < Minitest::Test
  TEST_CASES = [
    {
      input: {
        'line1' => '701 Mission Street',
        'line2' => 'Apartment 9C',
        'city' => 'San Francisco',
        'state' => 'CA',
        'postal_code' => '94104'
      },
      expected_kilometers: 20
    },
    {
      input: {
        'line1' => '917 Delores Street',
        'line2' => '',
        'city' => 'San Francisco',
        'state' => 'CA',
        'postal_code' => '94104'
      },
      expected_kilometers: 8
    }
  ].freeze

  def test_get_distance
    env = Temporalio::Testing::ActivityEnvironment.new

    TEST_CASES.each do |test_case|
      result = env.run(GetDistance, test_case[:input])
      assert_equal test_case[:expected_kilometers], result['kilometers']
    end
  end
end

class TestSendBillActivity < Minitest::Test
  def test_send_bill_typical_order
    env = Temporalio::Testing::ActivityEnvironment.new
    bill = {
      'customer_id' => 12_983,
      'order_number' => 'XD001',
      'description' => '2 large cheese pizzas',
      'amount' => 2600 # amount does not qualify for discount
    }

    result = env.run(SendBill, bill)

    assert_equal 'XD001', result['order_number']
    assert_equal 2600, result['amount']
  end

  def test_send_bill_applies_discount
    env = Temporalio::Testing::ActivityEnvironment.new
    bill = {
      'customer_id' => 62_312,
      'order_number' => 'DM202',
      'description' => '5 large cheese pizzas',
      'amount' => 6500 # amount qualifies for discount
    }

    result = env.run(SendBill, bill)

    assert_equal 'DM202', result['order_number']
    assert_equal 6000, result['amount']
  end

  def test_send_bill_fails_negative_amount
    env = Temporalio::Testing::ActivityEnvironment.new
    bill = {
      'customer_id' => 21_974,
      'order_number' => 'QU812',
      'description' => '1 large supreme pizza',
      'amount' => -1000
    }

    error = assert_raises(RuntimeError) do
      env.run(SendBill, bill)
    end

    assert_includes error.message, 'invalid charge amount'
  end
end
