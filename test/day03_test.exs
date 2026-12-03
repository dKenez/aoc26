defmodule Day03Test do
  use ExUnit.Case

  @example1_01 Day03.parse("data/day03/example1_01.txt")
  @example1_02 Day03.parse("data/day03/example1_02.txt")
  @example1_03 Day03.parse("data/day03/example1_03.txt")
  @example1_04 Day03.parse("data/day03/example1_04.txt")
  @example1_05 Day03.parse("data/day03/example1_05.txt")
  @example1_06 Day03.parse("data/day03/example1_06.txt")
  @example1_07 Day03.parse("data/day03/example1_07.txt")
  @example1_08 Day03.parse("data/day03/example1_08.txt")
  @example1_09 Day03.parse("data/day03/example1_09.txt")
  @example1_10 Day03.parse("data/day03/example1_10.txt")

  @example2_01 Day03.parse("data/day03/example2_01.txt")
  @example2_02 Day03.parse("data/day03/example2_02.txt")
  @example2_03 Day03.parse("data/day03/example2_03.txt")
  @example2_04 Day03.parse("data/day03/example2_04.txt")
  @example2_05 Day03.parse("data/day03/example2_05.txt")
  @example2_06 Day03.parse("data/day03/example2_06.txt")
  @example2_07 Day03.parse("data/day03/example2_07.txt")
  @example2_08 Day03.parse("data/day03/example2_08.txt")

  describe "part 1" do
    test "example 1" do
      assert Day03.part1(@example1_01) == 1
    end

    test "example 2" do
      assert Day03.part1(@example1_02) == 1
    end

    test "example 3" do
      assert Day03.part1(@example1_03) == 1
    end

    test "example 4" do
      assert Day03.part1(@example1_04) == 1
    end

    test "example 5" do
      assert Day03.part1(@example1_05) == 2
    end

    test "example 6" do
      assert Day03.part1(@example1_06) == 2
    end

    test "example 7" do
      assert Day03.part1(@example1_07) == 2
    end

    test "example 8" do
      assert Day03.part1(@example1_08) == 2
    end

    test "example 9" do
      assert Day03.part1(@example1_09) == 5
    end

    test "example 10" do
      assert Day03.part1(@example1_10) == 30
    end
  end

  describe "part 2" do
    test "example 1" do
      assert Day03.part2(@example2_01) == 1
    end

    test "example 2" do
      assert Day03.part2(@example2_02) == 1
    end

    test "example 3" do
      assert Day03.part2(@example2_03) == 1
    end

    test "example 4" do
      assert Day03.part2(@example2_04) == 1
    end

    test "example 5" do
      assert Day03.part2(@example2_05) == 6
    end

    test "example 6" do
      assert Day03.part2(@example2_06) == 6
    end

    test "example 7" do
      assert Day03.part2(@example2_07) == 5
    end

    test "example 8" do
      assert Day03.part2(@example2_08) == 196
    end
  end
end
