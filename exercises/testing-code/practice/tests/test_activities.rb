# frozen_string_literal: true

require 'minitest/autorun'
require 'temporalio/testing/activity_environment'
require_relative '../activities'

class TestTranslateTermActivity < Minitest::Test
  TEST_CASES = [
    {
      input: { 'term' => 'hello', 'language_code' => 'de' },
      expected_translation: 'Hallo'
    }
    # TODO add a second test case here
  ].freeze

  def test_success_translate_activity
    env = Temporalio::Testing::ActivityEnvironment.new

    TEST_CASES.each do |test_case|
      result = env.run(TranslateTerm, test_case[:input])
      assert_equal test_case[:expected_translation], result['translation']
    end
  end

  # TODO add `test_failed_translate_activity_bad_language_code` here
end
