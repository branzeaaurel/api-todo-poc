defmodule ApiTodoPoc.Todos.Commands.CreateTodo do
  @derive Jason.Encoder
  defstruct [
    :todo_id,
    :title,
    :description,
    :completed,
    :priority,
    :due_date
  ]
end
