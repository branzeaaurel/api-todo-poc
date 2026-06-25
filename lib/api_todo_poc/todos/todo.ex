defmodule ApiTodoPoc.Todos.Todo do
  use Ecto.Schema
  import Ecto.Changeset

  schema "todos" do
    field :title, :string
    field :description, :string
    field :completed, :boolean, default: false
    field :priority, :integer
    field :due_date, :date

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(todo, attrs) do
    todo
    |> cast(attrs, [:title, :description, :completed, :priority, :due_date])
    |> put_default(:priority, 2)
    |> put_default(:due_date, Date.add(Date.utc_today(), 30))
    |> validate_required([:title])
    |> validate_number(:priority, greater_than_or_equal_to: 1, less_than_or_equal_to: 5)
  end

  defp put_default(changeset, field, value) do
    case get_field(changeset, field) do
      nil -> put_change(changeset, field, value)
      _ -> changeset
    end
  end
end
