defmodule Day04Test do
  use ExUnit.Case

  @example1 Day04.parse("data/day04/example1.txt")
  @example2 Day04.parse("data/day04/example2.txt")

  describe "part 1" do
    test "example" do
      assert Day04.part1(@example1) == 16
    end
  end

  describe "part 2" do
    test "example" do
      assert Day04.part2(@example2) == 16
    end
  end
end
