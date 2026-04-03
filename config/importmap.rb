# Pin the application entrypoint so Rails can serve modular JavaScript without a bundler.
pin "application"
pin_all_from "app/javascript/lib", under: "lib"
