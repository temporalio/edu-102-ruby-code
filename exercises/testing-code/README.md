# Exercise 2: Testing the Translation Workflow

During this exercise, you will

- Run a unit test provided for the `translate_term` Activity
- Develop and run your own unit test for the `translate_term` Activity
- Write assertions for a Workflow test
- Uncover, diagnose, and fix a bug in the Workflow Definition
- Observe the time-skipping feature in the Workflow test environment

Make your changes to the code in the `practice` subdirectory (look for
`TODO` comments that will guide you to where you should make changes to
the code). If you need a hint or want to verify your changes, look at
the complete version in the `solution` subdirectory.

## Prerequisite: Ensure the Microservice is running

If you haven't already started the Translation Microservice used by this exercise,
do so in a separate terminal.

### Start the Microservice

1. Navigate to the `utilities` directory at the root level of the course
2. Change directories into the `microservice` directory
   1. `cd utilities/microservice`
3. Run the microservice
   1. `bundle exec ruby microservice.rb`

## Part A: Running a Test

We have provided a unit test for the `TranslateTerm` Activity
to get you started. This test verifies that the Activity correctly
translates the term "Hello" to German. Take a moment to study the
test, which you'll find in the `test_activities.rb` file in the `tests` directory.
Since the test runs the Activity, which in turn calls the microservice to do
the translation, you'll begin by starting that.

1. Navigate to `exercises/testing-code/practice`
2. Run the `bundle exec ruby tests/test_activities.rb` command to execute the provided test

## Part B: Add another test case for the Activity

In the previous step you verified that running `TranslateTerm` for Hello was
invoking properly. Now it is time to test if Goodbye is also working.

1. Edit the `tests/test_activities.rb` file
2. Copy the test case hash in the `TEST_CASES` array and paste it into the
   array, effectively creating a second entry to test the method on.
3. Change the term for the input hash in this second
   entry from `hello` to `goodbye`
4. Change the language code for the input hash in this
   second entry from `de` (German) to `lv` (Latvian)
5. Change the expected translation in this second
   entry from `Hallo` to `Ardievu`
6. Run the `bundle exec ruby tests/test_activities.rb` command to verify that the method was tested twice
   and that the test completed successfully.

## Part C: Test the Activity with Invalid Input

In addition to verifying that your code behaves correctly when used as
you intended, it is sometimes also helpful to verify its behavior with
unexpected input. The example below does this, testing that the Activity
returns the appropriate error when called with an invalid language code.

```ruby
def test_failed_translate_activity_bad_language_code
  env = Temporalio::Testing::ActivityEnvironment.new
  input = { 'term' => 'goodbye', 'language_code' => 'xq' }

  error = assert_raises(RuntimeError) do
    env.run(TranslateTerm, input)
  end

  assert_includes error.message, 'Invalid language code'
end
```

Take a moment to study this code, and then continue with the
following steps:

1. Edit the `tests/test_activities.rb` file
2. Copy the entire `test_failed_translate_activity_bad_language_code` method
   provided above and paste it at the bottom of the test class
3. Save the changes
4. Run `bundle exec ruby tests/test_activities.rb` again to run this new test, in addition to the others

## Part D: Test a Workflow Definition

1. Edit the `tests/test_workflow.rb` file
2. Add assertions for the following conditions
   - The `'hello_message'` field in the result is `Bonjour, Pierre`
   - The `'goodbye_message'` field in the result is `Au revoir, Pierre`
3. Save your changes
4. Run `bundle exec ruby tests/test_workflow.rb`. This will fail, due to a bug in the Workflow Definition.
5. Find and fix the bug in the Workflow Definition
6. Run the `bundle exec ruby tests/test_workflow.rb` command again to verify that you fixed the bug

There are two things to note about this test.

First, the test completes in under a second, even though the Workflow
Definition contains a `Temporalio::Workflow.sleep(15)` call that adds a 15-second delay
to the Workflow Execution. This is because of the time-skipping feature
provided by the test environment.

Second, the activities registered in the Worker indicate
that the Activity Definitions are executed as part of this Workflow
test. As you learned, you can test your Workflow Definition in isolation
from the Activity implementations by using mocks. The optional exercise
that follows provides an opportunity to try this for yourself.

### This is the end of the exercise.

## (Optional) Using Mock Activities in a Workflow Test

If you have time and would like an additional challenge,
continue with the following steps.

1. Make a copy of the existing Workflow Test by running
   `cp tests/test_workflow.rb tests/test_workflow_with_mocks.rb`
2. Edit the `test_workflow_with_mocks.rb` file
3. Create a new class to mock your Activity.
   1. Name it `TranslateTermMockedFrench` and have it inherit from
      `Temporalio::Activity::Definition`. Use `activity_name 'TranslateTerm'` to
      match the name of the activity it is mocking.
   2. In the body of your new mocked Activity's `execute` method, write an if statement that returns
      a hash containing `{ 'translation' => 'Bonjour' }` if the term
      that was passed in was `hello`. Otherwise
      return a hash containing `{ 'translation' => 'Au revoir' }`.
   3. The full mocked Activity is shown below:
   ```ruby
   class TranslateTermMockedFrench < Temporalio::Activity::Definition
     activity_name 'TranslateTerm'

     def execute(input)
       if input['term'] == 'hello'
         { 'translation' => 'Bonjour' }
       else
         { 'translation' => 'Au revoir' }
       end
     end
   end
   ```
4. In the Worker creation, replace `TranslateTerm` in the activities array
   with `TranslateTermMockedFrench`
5. Save your changes
6. Run `bundle exec ruby tests/test_workflow_with_mocks.rb` to run the tests