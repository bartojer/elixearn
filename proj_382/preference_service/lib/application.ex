defmodule PreferencesService.Application do
  use Application

  def start(_type, _args) do
    PreferencesService.Store.init()

    children = [
      PreferencesService.Server
    ]

    opts = [strategy: :one_for_one, name: PreferencesService.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
