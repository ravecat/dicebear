defmodule DiceBearTest do
  use ExUnit.Case, async: true

  doctest DiceBear

  test "loads the package root module" do
    assert Code.ensure_loaded?(DiceBear)
  end
end
