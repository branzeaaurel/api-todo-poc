defmodule ApiTodoPoc.Todos.Aggregates.Todo do
  alias ApiTodoPoc.Todos.Commands.CreateTodo
  alias ApiTodoPoc.Todos.Events.TodoCreated

  defstruct [
    :todo_id,
    :title,
    :description,
    :completed,
    :priority,
    :due_date
  ]

  def execute(%__MODULE__{todo_id: nil}, %CreateTodo{title: nil}) do
    {:error, :title_required}
  end

  def execute(%__MODULE__{todo_id: nil}, %CreateTodo{title: ""}) do
    {:error, :title_required}
  end

  def execute(%__MODULE__{todo_id: nil}, %CreateTodo{} = command) do
    %TodoCreated{
      todo_id: command.todo_id,
      title: command.title,
      description: command.description,
      completed: command.completed,
      priority: command.priority,
      due_date: command.due_date
    }
  end

  def apply(%__MODULE__{} = todo, %TodoCreated{} = event) do
    %__MODULE__{
      todo
      | todo_id: event.todo_id,
        title: event.title,
        description: event.description,
        completed: event.completed,
        priority: event.priority,
        due_date: event.due_date
    }
  end
end
