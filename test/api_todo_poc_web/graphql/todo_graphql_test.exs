defmodule ApiTodoPocWeb.TodoGraphqlTest do
  use ApiTodoPocWeb.ConnCase

  import ApiTodoPoc.TodosFixtures

  setup %{conn: conn} do
    {:ok, conn: put_req_header(conn, "accept", "application/json")}
  end

  describe "todos query" do
    test "returns existing todos", %{conn: conn} do
      todo = todo_fixture()

      query = """
      {
        todos {
          id
          title
          description
          completed
          priority
          dueDate
        }
      }
      """

      conn = post(conn, ~p"/api/graphql", query: query)

      assert %{"data" => %{"todos" => todos}} = json_response(conn, 200)
      assert is_list(todos)
      assert Enum.any?(todos, &(&1["title"] == todo.title))
    end
  end

  describe "createTodo mutation" do
    test "creates a todo with only title", %{conn: conn} do
      mutation = """
      mutation {
        createTodo(input: {title: "Learn Absinthe"}) {
          accepted
          todoId
        }
      }
      """

      conn = post(conn, ~p"/api/graphql", query: mutation)

      response = json_response(conn, 200)

      assert %{"data" => %{"createTodo" => payload}} = response
      refute Map.has_key?(response, "errors")

      assert payload["accepted"] == true
      refute is_nil(payload["todoId"])

      Process.sleep(300)
    end

    test "returns validation errors when title is missing", %{conn: conn} do
      mutation = """
      mutation {
        createTodo(input: {priority: 2}) {
          accepted
          todoId
        }
      }
      """

      conn = post(conn, ~p"/api/graphql", query: mutation)

      assert %{
               "data" => %{"createTodo" => nil},
               "errors" => [
                 %{
                   "code" => "BAD_USER_INPUT",
                   "details" => details,
                   "message" => "Validation failed"
                 }
                 | _
               ]
             } = json_response(conn, 200)

      assert %{"field" => "title", "message" => "can't be blank"} in details
    end
  end
end
