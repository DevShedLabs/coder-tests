defmodule LanguageTests do
  @moduledoc """Elixir language test for pattern matching and concurrency."""

  defmodule User do
    @enforce_keys [:id, :name, :role]
    defstruct [:id, :name, :role]
  end

  @type role :: :admin | :editor | :viewer
  @type user :: %User{id: pos_integer(), name: String.t(), role: role()}

  @spec privileged?(user()) :: boolean()
  def privileged?(%User{role: role}) when role in [:admin, :editor], do: true
  def privileged?(%User{}), do: false

  @spec describe(user()) :: String.t()
  def describe(%User{name: name, role: role}), do: "#{name} (#{role})"

  @spec worker(pid(), user()) :: no_return()
  def worker(parent, user) do
    send(parent, {:ready, user.id})

    receive do
      {:describe, sender} ->
        send(sender, {:description, describe(user)})
        worker(parent, user)
    end
  end

  def run do
    users = [
      %User{id: 1, name: "Alice", role: :admin},
      %User{id: 2, name: "Bob", role: :editor},
      %User{id: 3, name: "Carol", role: :viewer}
    ]

    admins = Enum.filter(users, &privileged?/1)
    pid = spawn(fn -> worker(self(), hd(admins)) end)
    send(pid, {:describe, self()})

    receive do
      {:ready, 1} -> :ok
      {:description, description} -> IO.puts(description)
    after
      1_000 -> raise "worker timeout"
    end

    IO.inspect(Enum.map(users, &describe/1), label: "users")
    Process.exit(pid, :normal)
    :ok
  end
end
