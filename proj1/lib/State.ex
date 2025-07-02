defmodule State do
  def start_bank(initial_balance \\ 0) do
    spawn(fn -> bank_loop(initial_balance) end)
  end
  defp bank_loop(balance) do
    receive do
      {:deposit, amount} ->
        bank_loop(balance + amount)
      {:withdraw, amount} ->
        bank_loop(balance - amount)
      {:balance, sender} ->
        send(sender, balance)
        bank_loop(balance)
    end
  end

  def start_vending_machine(initial_balance \\ 0) do
    spawn(fn -> vending_machine_loop(initial_balance) end)
  end
  defp vending_machine_loop(balance) do
    receive do
      {:insert, :dollar} ->
        # send(sender, balance + 1)
        vending_machine_loop(balance + 1)
      {:insert, :quarter} ->
        # send(sender, balance + 0.25)
        vending_machine_loop(balance + 0.25)
      {:insert, :dime} ->
        # send(sender, balance + 0.1)
        vending_machine_loop(balance + 0.1)
      {:insert, :nickel} ->
        # send(sender, balance + 0.05)
        vending_machine_loop(balance + 0.05)
      {:insert, :penny} ->
        # send(sender, balance + 0.01)
        vending_machine_loop(balance + 0.01)
      {sender, :buy, value} when value <= balance ->
        send(sender, {"Here is your item!", balance - value})
        vending_machine_loop(balance - value)
      {sender, :buy, _} ->
        send(sender, "Not enough funds")
        vending_machine_loop(balance)
      {sender, :balance} ->
        send(sender, balance)
        vending_machine_loop(balance)
      {sender, :cancel} ->
        send(sender, {:cancelling, balance})
        vending_machine_loop(0)
      _ ->
        IO.puts("error")
    end
  end

  def start_simple_vm(initial_balance \\ 0) do
    spawn(fn -> simple_vm_loop(initial_balance) end)
  end

  defp simple_vm_loop(balance) do
    receive do
      {:insert, amount} ->
        simple_vm_loop(balance + amount)
      {sender, :balance} ->
        send(sender, balance)
        simple_vm_loop(balance)
      {sender, :buy, cost} when cost < balance ->
        send(sender, {"Here is your item", balance - cost})
        simple_vm_loop(balance - cost)
      {sender, :buy, cost} ->
        send(sender, "Insert #{cost - balance} more")
        simple_vm_loop(balance)
      {sender, :cancel} ->
        send(sender, {:cancelling, balance})
        simple_vm_loop(0)
    end
  end


  def start_store(initial_inventory \\ []) do
    spawn(fn -> store_tracking_loop(initial_inventory) end)
  end
  defp store_tracking_loop(inventory) do
    receive do
      {:add, item} ->
        store_tracking_loop(inventory ++ [item])
      {:remove, item} ->
        store_tracking_loop(inventory -- [item])
      {sender, :inventory} ->
        send(sender, inventory)
        store_tracking_loop(inventory)
    end
  end
end

# 7, 8, 22, 35, 76
# as ma dz, di, s
# unola
# un m c . s
# k2o0o

# (35 is l in "Kids club")
# 60 is r in proshop
# 90 is h in weights
# sadis
# amdis
# sazis
# aadds

# asmazis
# asmadis

# 11, 12, 42, 25, 98
#
# 5 d/b t
# heito
# th . pad
# 5  c   e   e y
# 5cyey

# 1, 8, 19, 86
# i a. y he
