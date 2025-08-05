defmodule Proj1 do
  @moduledoc """
  Documentation for `Proj1`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> Proj1.hello()
      :world

  """
  def hello do
    :world
  end

  def unique_list?(list) do
    Enum.uniq(list) == list
  end

  def fib(0), do: 0
  def fib(1), do: 1

  def fib(number) when number > 0 do
    fib(number - 1) + fib(number - 2)
  end

  def remove_all(list, element) do
    Enum.reject(list, fn x -> x == element end)
  end

  def frequency(list) do
    Enum.frequencies(list)
  end

  def is_subset?([], _), do: true

  def is_subset?([head | tail], big_list) do
    case element_in_list?(head, big_list) do
      true -> is_subset?(tail, big_list)
      false -> false
    end
  end

  defp element_in_list?(_, []), do: false
  defp element_in_list?(x, [x | _]), do: true
  defp element_in_list?(x, [_ | tail]), do: element_in_list?(x, tail)

  def remove_each([], _element), do: []
  def remove_each([element | tail], element), do: tail
  def remove_each([head | tail], element), do: [head | remove_each(tail, element)]

  def start do
    spawn(fn -> stateless_loop() end)
  end

  defp stateless_loop do
    receive do
      {:say_hello, sender} ->
        send(sender, {:ok, "Hello!"})
        stateless_loop()

      {:say_goodbye, sender} ->
        send(sender, {:ok, "Goodbye!"})
        stateless_loop()

      :stop ->
        :ok

      _ ->
        IO.puts("Unknown message")
        stateless_loop()
    end
  end

  def start_chat do
    spawn(fn -> chat_loop([]) end)
  end

  def chat_loop(chat_list) do
    receive do
      {:new, message} ->
        chat_loop(chat_list ++ [message])

      {sender, :read} ->
        send(sender, chat_list)
        chat_loop(chat_list)
    end
  end

  def start_find_max do
    spawn(fn -> max_value_loop() end)
  end

  defp max_value_loop do
    receive do
      {sender, list} ->
        send(sender, Enum.max(list))
        max_value_loop()
    end
  end

  def start_trim_lower do
    spawn(fn -> trim_lower_loop() end)
  end

  defp trim_lower_loop do
    receive do
      {sender, string} ->
        send(sender, String.trim(String.downcase(string)))
        trim_lower_loop()
    end
  end

  def start_slice do
    spawn(fn -> slice_loop() end)
  end

  defp slice_loop do
    receive do
      {sender, string, start, length} ->
        send(sender, String.slice(string, start, length))
        slice_loop()
    end
  end

  def start_json_parse do
    spawn(fn -> json_parse_loop() end)
  end

  defp json_parse_loop do
    receive do
      {sender, json_string} ->
        send(sender, Jason.decode(json_string))
    end
  end

  def jrec(json_proc, message) do
    send(json_proc, {self(), message})

    receive do
      {:ok, map} ->
        map

      {:error, reason} ->
        reason
    end
  end

  def start_contains do
    spawn(fn -> contains_loop?() end)
  end

  defp contains_loop?() do
    receive do
      {sender, word, text} ->
        send(sender, String.contains?(text, word))
        contains_loop?()

      {sender, _} ->
        send(sender, :error)
        contains_loop?()
    end
  end

  def start_format_date do
    spawn(fn -> format_date_loop() end)
  end

  defp format_date_loop do
    receive do
      {receiver, day, month, year} ->
        send(receiver, "#{month}/#{day}/#{year}")
        format_date_loop()
    end
  end
end
