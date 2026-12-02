# IEx.configure(inspect: [charlists: :as_lists])

defmodule Day2 do
  def preprocess(file_name) do
    File.read!(file_name)
    |> String.trim()
    |> String.split("", trim: true)
  end

  def find_pos(order) do
    "roygbv"
    |> String.split("", trim: true)
    |> Enum.find_index(fn x -> x == order end)
  end

  def distance_to_next(curr_pos, next_pos) do
    rem(5 + rem(next_pos-curr_pos, 6), 6) + 1
  end

  def reduction_fn(next, acc) do
    next_pos = find_pos(next)

    %{:pos => next_pos, :dist => acc.dist + distance_to_next(acc.pos, next_pos)}
  end

  def solve_1(file_name) do
    file_name
    |> preprocess
    |> Enum.reduce(%{pos: 0, dist: 0}, &reduction_fn/2)
    |> Map.fetch!(:dist)
  end

  def sort_fn(x) do
    order = "rvbgyo" |> String.graphemes() |> Enum.with_index() |> Map.new()
    order[x]
  end

  def reduction_fn2(next, acc) do
    next_order = elem(next, 0)
    next_count = elem(next, 1)

    next_pos = find_pos(next_order)

    %{:pos => next_pos, :dist => acc.dist + distance_to_next(acc.pos, next_pos) + (next_count - 1) * 6}
  end

  def solve_2(file_name) do
    file_name
    |> preprocess
    |> Enum.frequencies
    |> Enum.sort_by(&sort_fn(elem(&1, 0)))
    |> Enum.reduce(%{pos: 0, dist: 0}, &reduction_fn2/2)
    |> Map.fetch!(:dist)
  end
end

example_1_1 = Day2.solve_1("data/day2_test1.txt")
example_1_2 = Day2.solve_1("data/day2_test2.txt")
example_1_3 = Day2.solve_1("data/day2_test3.txt")
solution_1 = Day2.solve_1("data/day2.txt")

example_2_1 = Day2.solve_2("data/day2_test4.txt")
example_2_2 = Day2.solve_2("data/day2_test5.txt")
example_2_3 = Day2.solve_2("data/day2_test6.txt")
example_2_4 = Day2.solve_2("data/day2_test7.txt")
solution_2 = Day2.solve_2("data/day2.txt")

IO.puts("Part 1")
IO.puts("Solution to example 1: " <> Integer.to_string(example_1_1))
IO.puts("Solution to example 2: " <> Integer.to_string(example_1_2))
IO.puts("Solution to example 3: " <> Integer.to_string(example_1_3))
IO.puts("Solution to problem  : " <> Integer.to_string(solution_1))

IO.puts("Part 2")
IO.puts("Solution to example 1: " <> Integer.to_string(example_2_1))
IO.puts("Solution to example 2: " <> Integer.to_string(example_2_2))
IO.puts("Solution to example 3: " <> Integer.to_string(example_2_3))
IO.puts("Solution to example 4: " <> Integer.to_string(example_2_4))
IO.puts("Solution to problem  : " <> Integer.to_string(solution_2))
