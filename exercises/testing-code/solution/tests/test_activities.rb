# frozen_string_literal: true

require 'minitest/autorun'
require 'temporalio/testing/activity_environment'
require_relative '../activities'

class TestTranslateTermActivity < Minitest::Test
  TEST_CASES = [
    {
      input: { 'term' => 'hello', 'language_code' => 'de' },
      expected_translation: 'Hallo'
    },
    {
      input: { 'term' => 'goodbye', 'language_code' => 'lv' },
      expected_translation: 'Ardievu'
    }
  ].freeze

  def test_success_translate_activity
    env = Temporalio::Testing::ActivityEnvironment.new

    TEST_CASES.each do |test_case|
      result = env.run(TranslateTerm, test_case[:input])
      assert_equal test_case[:expected_translation], result['translation']
    end
  end

  def test_failed_translate_activity_bad_language_code
    env = Temporalio::Testing::ActivityEnvironment.new
    input = { 'term' => 'goodbye', 'language_code' => 'xq' }

    error = assert_raises(RuntimeError) do
      env.run(TranslateTerm, input)
    end

    assert_includes error.message, 'Invalid language code'
  end
end
