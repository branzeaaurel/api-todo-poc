defmodule ApiTodoPoc.Todos.Queries do
  alias ApiTodoPoc.Todos

  def list_todos do
    Todos.list_todos()
  end
end
