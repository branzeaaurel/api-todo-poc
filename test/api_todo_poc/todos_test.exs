defmodule ApiTodoPoc.TodosTest do
  use ApiTodoPoc.DataCase

  alias ApiTodoPoc.Todos

  describe "todos" do
    alias ApiTodoPoc.Todos.Todo

    import ApiTodoPoc.TodosFixtures

    @invalid_attrs %{priority: nil, description: nil, title: nil, completed: nil, due_date: nil}

    test "list_todos/0 returns all todos" do
      todo = todo_fixture()
      assert Todos.list_todos() == [todo]
    end

    test "get_todo!/1 returns the todo with given id" do
      todo = todo_fixture()
      assert Todos.get_todo!(todo.id) == todo
    end

    test "create_todo/1 with valid data creates a todo" do
      valid_attrs = %{
        priority: 3,
        description: "some description",
        title: "some title",
        completed: true,
        due_date: ~D[2026-06-24]
      }

      assert {:ok, %Todo{} = todo} = Todos.create_todo(valid_attrs)
      assert todo.priority == 3
      assert todo.description == "some description"
      assert todo.title == "some title"
      assert todo.completed == true
      assert todo.due_date == ~D[2026-06-24]
    end

    test "create_todo/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Todos.create_todo(@invalid_attrs)
    end

    test "update_todo/2 with valid data updates the todo" do
      todo = todo_fixture()

      update_attrs = %{
        priority: 4,
        description: "some updated description",
        title: "some updated title",
        completed: false,
        due_date: ~D[2026-06-25]
      }

      assert {:ok, %Todo{} = todo} = Todos.update_todo(todo, update_attrs)
      assert todo.priority == 4
      assert todo.description == "some updated description"
      assert todo.title == "some updated title"
      assert todo.completed == false
      assert todo.due_date == ~D[2026-06-25]
    end

    test "update_todo/2 with invalid data returns error changeset" do
      todo = todo_fixture()
      assert {:error, %Ecto.Changeset{}} = Todos.update_todo(todo, @invalid_attrs)
      assert todo == Todos.get_todo!(todo.id)
    end

    test "delete_todo/1 deletes the todo" do
      todo = todo_fixture()
      assert {:ok, %Todo{}} = Todos.delete_todo(todo)
      assert_raise Ecto.NoResultsError, fn -> Todos.get_todo!(todo.id) end
    end

    test "change_todo/1 returns a todo changeset" do
      todo = todo_fixture()
      assert %Ecto.Changeset{} = Todos.change_todo(todo)
    end
  end
end
