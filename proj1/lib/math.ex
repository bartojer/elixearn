defmodule Math do

def add(firstNumber, secondNumber) do
  firstNumber + secondNumber
end

def every_second([]), do: []
def every_second([_]), do: []
def every_second(list) do
  [_ | tail] = list
  [second | t] = tail
  [second | every_second(t)]
end

end
