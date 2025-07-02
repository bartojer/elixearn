defmodule PreferenceServiceTest do
  use ExUnit.Case
  doctest PreferenceService

  test "greets the world" do
    assert PreferenceService.hello() == :world
  end
end
