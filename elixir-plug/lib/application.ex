defmodule ScalixElixir.Router do
  use Plug.Router
  plug :match
  plug :dispatch
  get "/health", do: send_resp(conn, 200, ~s({"status":"ok","runtime":"elixir"}))
  get "/", do: send_resp(conn, 200, ~s({"message":"Hello from Elixir on Scalix Run"}))
  match _, do: send_resp(conn, 404, "not found")
end

defmodule ScalixElixir.Application do
  use Application
  def start(_type, _args) do
    port = String.to_integer(System.get_env("PORT", "8080"))
    children = [{Bandit, plug: ScalixElixir.Router, ip: {0, 0, 0, 0}, port: port}]
    Supervisor.start_link(children, strategy: :one_for_one)
  end
end
