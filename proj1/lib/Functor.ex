defmodule Functor do
  def change_2d(graph_list, lambda) do
    for {node, value} <- graph_list do lambda.({node, value}) end
  end



  # chains a set of functions that maps over a list to double its elements, filters out odd numbers, and reduces the result to a product.
  def chain(data, []), do: data
  def chain(data, [lambda | rest]) do
    chain(lambda.(data), rest)
  end

  def reject_odd(list) do
    Enum.reject(list, fn x -> rem(x, 2) != 0 end)
  end

  def double(list) do
    Enum.map(list, fn x -> x * 2 end)
  end

  def product(list) do
    List.foldl(list, 1, fn x, acc -> x * acc end)
  end
end
