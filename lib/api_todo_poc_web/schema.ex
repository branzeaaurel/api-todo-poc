defmodule ApiTodoPocWeb.Schema do
  use Absinthe.Schema

  alias ApiTodoPoc.Todos

  object :todo do
    field :id, non_null(:id)
    field :title, non_null(:string)
    field :description, :string
    field :completed, non_null(:boolean)
    field :priority, :integer
    field :due_date, :string
  end

  input_object :create_todo_input do
    field :title, :string
    field :description, :string
    field :completed, :boolean
    field :priority, :integer
    field :due_date, :string
  end

  object :todo_error do
    field :field, non_null(:string)
    field :message, non_null(:string)
  end

  object :create_todo_payload do
    field :todo, :todo
    field :errors, list_of(:todo_error)
  end

  query do
    field :todos, list_of(:todo) do
      resolve(fn _parent, _args, _resolution ->
        {:ok, Todos.list_todos()}
      end)
    end
  end

  mutation do
    field :create_todo, type: :create_todo_payload do
      arg(:input, non_null(:create_todo_input))

      resolve(fn %{input: input}, _resolution ->
        case Todos.create_todo(input) do
          {:ok, todo} ->
            {:ok, %{todo: todo, errors: []}}

          {:error, changeset} ->
            errors =
              changeset.errors
              |> Enum.map(fn {field, {message, _}} ->
                %{field: to_string(field), message: message}
              end)

            {:ok, %{errors: errors}}
        end
      end)
    end
  end
end
