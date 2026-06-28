defmodule ApiTodoPoc.Todos.Events.TodoCreated do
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
