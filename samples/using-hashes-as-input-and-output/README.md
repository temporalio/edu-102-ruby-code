# Optional: Using Hashes for Data

In this example, you will see how Hashes are used to represent input
and output data of Workflow and Activity Definitions.

## Prerequisite: Ensure the Microservice is running

If you haven't already started the Translation Microservice used by this exercise,
do so in a separate terminal.

### Start the Microservice

1. Navigate to the `utilities` directory at the root level of the course
2. Change directories into the `microservice` directory
   1. `cd utilities/microservice`
3. Run the microservice
   1. `bundle exec ruby microservice.rb`

## Part A: Observing the Use of Hashes in Workflows

This sample provides an improved version of the translation Workflow used in
Temporal 101. The Workflow follows the best practice of using objects to represent
input parameters and return values.

Look at the code in the `shared.rb` file to see the constants defined for
the Workflows. After this, look at the `workflow.rb` file to see
how Hash values are passed in and used in the Workflow code. Finally, look at
`starter.rb` to see how the input parameters are created and passed into the Workflow.

## Part B: Observing the Use of Hashes in Activities

Now let's take a look at how we used Hashes to represent input and output data
in Activity definitions.

Take a look at the `activities.rb` file to see how the `TranslateTerm` activity
takes in a Hash as an input parameter with keys `:term` and `:language_code`. Also
notice how that method returns a Hash for the output.

## Part C: Run the Translation Workflow

To run the workflow

1. In one terminal, start the Worker by running `bundle exec ruby worker.rb`
2. In another terminal, execute the Workflow by running `bundle exec ruby starter.rb Angela fr`
   (replace `Angela` with your first name), which should display customized greeting and farewell messages in French.

It's common for a single Workflow Definition to be executed multiple times,
each time using a different input. Feel free to experiment with this by specifying
a different language code when starting the Workflow. The translation service
currently supports the following languages:

- `de`: German
- `es`: Spanish
- `fr`: French
- `lv`: Latvian
- `mi`: Maori
- `sk`: Slovak
- `tr`: Turkish
- `zu`: Zulu

### This is the end of the exercise.
