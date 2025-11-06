defmodule SpikeEmail.MixProject do
  use Mix.Project

  def project do
    [
      app: :spike_email,
      version: "0.1.0",
      elixir: "~> 1.19",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {SpikeEmail.Application, []}
    ]
  end

  defp deps do
    [
      {:swoosh, "~> 1.19"},
      {:finch, "~>0.16"},
      {:jason, "~> 1.4"}
    ]
  end
end
