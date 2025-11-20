version 1.0

task hello {
    input {
      String name
    }

    command {
        echo "Hello ${name}!"
    }

    runtime {
        docker: "debian:stable-slim"
    }

    output {
        File response = stdout()
    }
}

workflow quick_hello {
  input {
    String name = "World"
  }

  call hello {
      input:
        name = name,
  }
}
