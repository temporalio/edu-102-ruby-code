# Age Estimation Workflow

This example provides a Workflow that can estimate someone's age,
based on their given name. It uses a single Activity implementation,
which calls a remote API to retrieve this estimation.

Start the Worker:

```
ruby worker.rb
```

In addition to the Worker, it also includes a file `starter.rb`
that you can use to run the Workflow (pass a name to use as input
on the command line when invoking it).

```
ruby starter.rb Betty
```

This will output a message with the name and estimated age:

```
Betty has an estimated age of 76
```

This queries an external API which randomizes the age so the output might not be exactly the same. Additionally, this example provides tests for the Workflow
and Activity code.
