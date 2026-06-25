defmodule ApiTodoPoc.TodosFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `ApiTodoPoc.Todos` context.
  """

  @doc """
  Generate a todo.
  """
  def todo_fixture(attrs \\ %{}) do
    {:ok, todo} =
      attrs
      |> Enum.into(%{
        completed: true,
        description: "some description",
        due_date: ~D[2026-06-24],
        priority: 3,
        title: "some title"
      })
      |> ApiTodoPoc.Todos.create_todo()

    todo
  end
end
