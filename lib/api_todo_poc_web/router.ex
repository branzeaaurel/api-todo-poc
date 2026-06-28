defmodule ApiTodoPocWeb.Router do
  use ApiTodoPocWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", ApiTodoPocWeb do
    pipe_through :api

    resources "/todos", TodoController, except: [:new, :edit]
  end

  scope "/api" do
    pipe_through :api

    forward "/graphql", Absinthe.Plug, schema: ApiTodoPocWeb.Schema
  end

  if Mix.env() == :dev do
    scope "/api" do
      forward "/graphiql", Absinthe.Plug.GraphiQL,
        schema: ApiTodoPocWeb.Schema,
        interface: :simple,
        default_url: "/api/graphql"
    end
  end
end
