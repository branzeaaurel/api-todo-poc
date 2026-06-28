defmodule ApiTodoPoc.Todos.Projectors.TodoProjector do
  use Commanded.Projections.Ecto,
    application: ApiTodoPoc.CommandedApp,
    repo: ApiTodoPoc.Repo,
    name: "TodoProjector"

  alias ApiTodoPoc.Todos.Events.TodoCreated
  alias ApiTodoPoc.Todos.Todo

  project(%TodoCreated{} = event, _metadata, fn multi ->
    changeset = Todo.changeset(%Todo{}, Map.from_struct(event))
    Ecto.Multi.insert(multi, :todo, changeset)
  end)
end
