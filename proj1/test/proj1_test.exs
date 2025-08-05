defmodule Proj1Test do
  use ExUnit.Case
  doctest Proj1

  test "greets the world" do
    assert Proj1.hello() == :world
  end

  test "remove_each only removes first occurrence" do
    assert Proj1.remove_each([1, 2, 1, 3], 1) == [2, 1, 3]
  end
end
