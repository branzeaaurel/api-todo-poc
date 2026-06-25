defmodule ApiTodoPoc.Repo do
  use Ecto.Repo,
    otp_app: :api_todo_poc,
    adapter: Ecto.Adapters.Postgres
end
