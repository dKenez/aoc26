defmodule Day02Test do
  use ExUnit.Case

  @example1_1 Day02.parse("data/day02/example1_1.txt")
  @example1_2 Day02.parse("data/day02/example1_2.txt")
  @example1_3 Day02.parse("data/day02/example1_3.txt")

  @example2_1 Day02.parse("data/day02/example2_1.txt")
  @example2_2 Day02.parse("data/day02/example2_2.txt")
  @example2_3 Day02.parse("data/day02/example2_3.txt")
  @example2_4 Day02.parse("data/day02/example2_4.txt")

  describe "part 1" do
    test "example 1" do
      assert Day02.part1(@example1_1) == 11
    end

    test "example 2" do
      assert Day02.part1(@example1_2) == 30
    end

    test "example 3" do
      assert Day02.part1(@example1_3) == 35
    end
  end

  describe "part 2" do
    test "example 1" do
      assert Day02.part2(@example2_1) == 32
    end

    test "example 2" do
      assert Day02.part2(@example2_2) == 33
    end

    test "example 3" do
      assert Day02.part2(@example2_3) == 55
    end

    test "example 4" do
      assert Day02.part2(@example2_4) == 103
    end
  end
end
