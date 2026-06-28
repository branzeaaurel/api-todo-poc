# This file is responsible for configuring your application
# and its dependencies with the aid of the Config module.
#
# This configuration file is loaded before any dependency and
# is restricted to this project.

# General application configuration
import Config

config :api_todo_poc,
  ecto_repos: [ApiTodoPoc.Repo],
  generators: [timestamp_type: :utc_datetime],
  event_stores: [ApiTodoPoc.EventStore]

config :api_todo_poc, ApiTodoPoc.EventStore,
  serializer: EventStore.JsonSerializer,
  username: "postgres",
  password: "postgres",
  database: "api_todo_poc_eventstore",
  hostname: "postgres",
  port: 5432,
  pool_size: 10

# Configure the endpoint
config :api_todo_poc, ApiTodoPocWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Bandit.PhoenixAdapter,
  render_errors: [
    formats: [json: ApiTodoPocWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: ApiTodoPoc.PubSub,
  live_view: [signing_salt: "o4FPWCLv"]

# Configure Elixir's Logger
config :logger, :default_formatter,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

# Use Jason for JSON parsing in Phoenix
config :phoenix, :json_library, Jason

# Import environment specific config. This must remain at the bottom
# of this file so it overrides the configuration defined above.
import_config "#{config_env()}.exs"
