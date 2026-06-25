defmodule ApiTodoPocWeb.TodoControllerTest do
  use ApiTodoPocWeb.ConnCase

  import ApiTodoPoc.TodosFixtures
  alias ApiTodoPoc.Todos.Todo

  @create_attrs %{
    priority: 3,
    description: "some description",
    title: "some title",
    completed: true,
    due_date: ~D[2026-06-24]
  }
  @update_attrs %{
    priority: 4,
    description: "some updated description",
    title: "some updated title",
    completed: false,
    due_date: ~D[2026-06-25]
  }
  @invalid_attrs %{priority: nil, description: nil, title: nil, completed: nil, due_date: nil}

  setup %{conn: conn} do
    {:ok, conn: put_req_header(conn, "accept", "application/json")}
  end

  describe "index" do
    test "lists all todos", %{conn: conn} do
      conn = get(conn, ~p"/api/todos")
      assert json_response(conn, 200)["data"] == []
    end
  end

  describe "create todo" do
    test "renders todo when data is valid", %{conn: conn} do
      conn = post(conn, ~p"/api/todos", todo: @create_attrs)
      assert %{"id" => id} = json_response(conn, 201)["data"]

      conn = get(conn, ~p"/api/todos/#{id}")

      assert %{
               "id" => ^id,
               "completed" => true,
               "description" => "some description",
               "due_date" => "2026-06-24",
               "priority" => 3,
               "title" => "some title"
             } = json_response(conn, 200)["data"]
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post(conn, ~p"/api/todos", todo: @invalid_attrs)
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "update todo" do
    setup [:create_todo]

    test "renders todo when data is valid", %{conn: conn, todo: %Todo{id: id} = todo} do
      conn = put(conn, ~p"/api/todos/#{todo}", todo: @update_attrs)
      assert %{"id" => ^id} = json_response(conn, 200)["data"]

      conn = get(conn, ~p"/api/todos/#{id}")

      assert %{
               "id" => ^id,
               "completed" => false,
               "description" => "some updated description",
               "due_date" => "2026-06-25",
               "priority" => 4,
               "title" => "some updated title"
             } = json_response(conn, 200)["data"]
    end

    test "renders errors when data is invalid", %{conn: conn, todo: todo} do
      conn = put(conn, ~p"/api/todos/#{todo}", todo: @invalid_attrs)
      assert json_response(conn, 422)["errors"] != %{}
    end
  end

  describe "delete todo" do
    setup [:create_todo]

    test "deletes chosen todo", %{conn: conn, todo: todo} do
      conn = delete(conn, ~p"/api/todos/#{todo}")
      assert response(conn, 204)

      conn = get(conn, ~p"/api/todos/#{todo}")
      assert response(conn, 404)
    end
  end

  defp create_todo(_) do
    todo = todo_fixture()

    %{todo: todo}
  end
end
