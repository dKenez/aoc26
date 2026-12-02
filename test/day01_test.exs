defmodule Day01Test do
  use ExUnit.Case

  @example Day01.parse("data/day01/example.txt")

  describe "part 1" do
    test "example" do
      assert Day01.part1(@example) == 186_276
    end
  end

  describe "part 2" do
    test "example" do
      assert Day01.part2(@example) == 193_050
    end
  end
end
