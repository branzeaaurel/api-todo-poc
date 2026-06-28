defmodule ApiTodoPoc.CommandedApp do
  use Commanded.Application,
    otp_app: :api_todo_poc,
    event_store: [
      adapter: Commanded.EventStore.Adapters.EventStore,
      event_store: ApiTodoPoc.EventStore
    ]

  router(ApiTodoPoc.Todos.Router)
end
