defmodule ScalixElixir.MixProject do
  use Mix.Project
  def project do
    [app: :scalix_elixir, version: "0.1.0", elixir: "~> 1.17", deps: [{:bandit, "~> 1.5"}, {:plug, "~> 1.16"}]]
  end
  def application do
    [extra_applications: [:logger], mod: {ScalixElixir.Application, []}]
  end
end
