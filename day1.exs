# IEx.configure(inspect: [charlists: :as_lists])

defmodule Day1 do
  def preprocess(contents) do
    contents
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
  end

  def postprocess(sorted) do
    sorted
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.reduce(1, fn x, acc -> x * acc end)
  end

  def solve_1(contents) do
    contents
    |> preprocess
    |> Enum.sort_by(&elem(&1, 1), :desc)
    |> postprocess
  end

  def solve_2(contents) do
    contents
    |> preprocess
    |> Enum.sort_by(&elem(&1, 1), :asc)
    |> postprocess
  end
end

example_1 = Day1.solve_1(File.read!("data/day1_test.txt"))
solution_1 = Day1.solve_1(File.read!("data/day1.txt"))

example_2 = Day1.solve_2(File.read!("data/day1_test.txt"))
solution_2 = Day1.solve_2(File.read!("data/day1.txt"))

IO.puts("Part 1")
IO.puts("Solution to example: " <> Integer.to_string(example_1))
IO.puts("Solution to problem: " <> Integer.to_string(solution_1))

IO.puts("Part 2")
IO.puts("Solution to example: " <> Integer.to_string(example_2))
IO.puts("Solution to problem: " <> Integer.to_string(solution_2))
