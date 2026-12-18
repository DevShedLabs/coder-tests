ExUnit.start()

defmodule LanguageTestsTest do
  use ExUnit.Case, async: true

  test "filters privileged users and formats records" do
    users = [
      %{id: 1, name: "Alice", role: :admin},
      %{id: 2, name: "Bob", role: :viewer}
    ]

    privileged = Enum.filter(users, &(&1.role in [:admin, :editor]))

    assert length(privileged) == 1
    assert Enum.map(users, &"#{&1.name}:#{&1.role}") == ["Alice:admin", "Bob:viewer"]
  end

  test "pattern matching handles tagged results" do
    result = {:ok, %{name: "Coder", count: 3}}

    assert {:ok, %{name: name, count: count}} = result
    assert name == "Coder"
    assert count > 0
  end
end
