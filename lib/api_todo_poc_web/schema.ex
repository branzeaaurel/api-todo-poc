defmodule ApiTodoPocWeb.Schema do
  use Absinthe.Schema

  alias ApiTodoPoc.Todos.Commands.CreateTodo
  alias ApiTodoPoc.CommandedApp
  alias ApiTodoPoc.Todos.Queries

  import_types(Absinthe.Type.Custom)

  object :todo do
    field :id, non_null(:id)
    field :title, non_null(:string)
    field :description, :string
    field :completed, non_null(:boolean)
    field :priority, :integer
    field :due_date, :date
  end

  object :create_todo_payload do
    field :accepted, non_null(:boolean)
    field :todo_id, non_null(:id)
  end

  input_object :create_todo_input do
    field :title, :string
    field :description, :string
    field :completed, :boolean
    field :priority, :integer
    field :due_date, :date
  end

  query do
    field :todos, list_of(:todo) do
      resolve(fn _parent, _args, _resolution ->
        {:ok, Queries.list_todos()}
      end)
    end
  end

  mutation do
    field :create_todo, type: :create_todo_payload do
      arg(:input, non_null(:create_todo_input))

      resolve(fn %{input: input}, _resolution ->
        todo_id = Ecto.UUID.generate()

        command = %CreateTodo{
          todo_id: todo_id,
          title: Map.get(input, :title),
          description: Map.get(input, :description),
          completed: Map.get(input, :completed) || false,
          priority: Map.get(input, :priority) || 2,
          due_date: Map.get(input, :due_date) || Date.add(Date.utc_today(), 30)
        }

        case CommandedApp.dispatch(command) do
          :ok ->
            {:ok, %{accepted: true, todo_id: todo_id}}

          {:error, :title_required} ->
            {:error,
             %{
               message: "Validation failed",
               code: "BAD_USER_INPUT",
               details: [%{field: "title", message: "can't be blank"}]
             }}

          {:error, reason} ->
            {:error,
             %{
               message: "Command dispatch failed",
               code: "COMMAND_DISPATCH_FAILED",
               details: inspect(reason)
             }}
        end
      end)
    end
  end
end
