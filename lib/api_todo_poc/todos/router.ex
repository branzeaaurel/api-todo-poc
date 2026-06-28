defmodule ApiTodoPoc.Todos.Router do
  use Commanded.Commands.Router

  alias ApiTodoPoc.Todos.Commands.CreateTodo
  alias ApiTodoPoc.Todos.Aggregates.Todo

  dispatch(CreateTodo, to: Todo, identity: :todo_id)
end
