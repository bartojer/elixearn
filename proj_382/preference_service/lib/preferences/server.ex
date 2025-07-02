defmodule PreferencesService.Server do
  use GenServer
  alias PreferencesService.Store
  alias PreferencesService.Types

  def start_link(_), do: GenServer.start_link(MODULE, %{}, name: MODULE)

  @impl true
  def init(state), do: {:ok, state}

  @impl true
  def handle_call({:get, user_id}, _from, state) do
    prefs = Store.get(user_id) || Types.default_preferences()
    {:reply, prefs, state}
  end

  @impl true
  def handle_cast({:set, user_id, key_path, value}, state) do
    Store.update(user_id, key_path, value)
    {:noreply, state}
  end
end
