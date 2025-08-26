defmodule ExUnitPinnedVariablesOrderTest do
  use ExUnit.Case
  doctest ExUnitPinnedVariablesOrder

  test "variables are used in the same order they were defined" do
    var_a = "one"
    var_b = "two"
    var_c = "three"
    var_d = "four"

    assert %{a: ^var_a, b: ^var_c, c: ^var_c, d: ^var_d} = build(var_a, var_b, var_c, var_d)
  end

  test "variables are used in the reversed order they were defined" do
    var_a = "one"
    var_b = "two"
    var_c = "three"
    var_d = "four"

    assert %{a: ^var_d, b: ^var_c, c: ^var_b, d: ^var_a} = build(var_a, var_b, var_c, var_d)
  end

  test "variables are used defined in a reversed alphabetically order" do
    var_d = "four"
    var_c = "three"
    var_b = "two"
    var_a = "one"

    assert %{a: ^var_a, b: ^var_c, c: ^var_c, d: ^var_d} = build(var_a, var_b, var_c, var_d)
  end

  defp build(a, b, c, d) do
    %{
      a: a,
      b: b,
      c: c,
      d: d
    }
  end
end
