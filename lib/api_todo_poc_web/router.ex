defmodule ApiTodoPocWeb.Router do
  use ApiTodoPocWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", ApiTodoPocWeb do
    pipe_through :api

    resources "/todos", TodoController, except: [:new, :edit]
  end
end
