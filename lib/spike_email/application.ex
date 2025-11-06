defmodule SpikeEmail.Application do
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {Finch, name: SpikeEmail.Finch}
    ]

    opts = [strategy: :one_for_one, name: SpikeEmail.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
