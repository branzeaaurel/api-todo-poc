import Config

# Configure your database
#
# The MIX_TEST_PARTITION environment variable can be used
# to provide built-in test partitioning in CI environment.
# Run `mix help test` for more information.
config :api_todo_poc, ApiTodoPoc.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "postgres",
  database: "api_todo_poc_test#{System.get_env("MIX_TEST_PARTITION")}",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: System.schedulers_online() * 2

config :api_todo_poc, ApiTodoPoc.EventStore,
  serializer: EventStore.JsonSerializer,
  username: "postgres",
  password: "postgres",
  database: "api_todo_poc_eventstore_test",
  hostname: "postgres",
  port: 5432,
  pool_size: 10

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :api_todo_poc, ApiTodoPocWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "kogjSTaz1sVYDPUmQAVLGIk1pWmw3HYcwg1p9zX4yWjWQbyx/eA55Dr5iP8aCiKE",
  server: false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime

# Sort query params output of verified routes for robust url comparisons
config :phoenix,
  sort_verified_routes_query_params: true
