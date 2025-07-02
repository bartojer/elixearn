defmodule PreferencesService.Store do
  @table :preferences_store
  alias PreferencesService.Types

  def init do
    :ets.new(@table, [:named_table, :set, :public, read_concurrency: true])
  end

  def get(user_id) do
    case :ets.lookup(@table, user_id) do
      [{^user_id, prefs}] -> prefs
      _ -> nil
    end
  end

  def update(user_id, key_path, value) do
    prefs = get(user_id) || Types.default_preferences()
    updated = put_in(prefs, key_path, value)
    :ets.insert(@table, {user_id, updated})
  end
end
