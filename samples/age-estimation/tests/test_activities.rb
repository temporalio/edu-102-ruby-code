# frozen_string_literal: true

require 'minitest/autorun'
require 'temporalio/testing/activity_environment'
require_relative '../activities'

class TestRetrieveEstimateActivity < Minitest::Test
  def test_retrieve_estimate
    env = Temporalio::Testing::ActivityEnvironment.new
    result = env.run(RetrieveEstimate, 'Mason')
    assert_equal 40, result['age']
  end
end
