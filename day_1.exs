# IEx.configure(inspect: [charlists: :as_lists])

defmodule Day1 do
  def solve_1(contents) do
    contents
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), :desc)
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.reduce(1, fn x, acc -> x * acc end)
  end

  def solve_2(contents) do
    contents
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), :asc)
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.reduce(1, fn x, acc -> x * acc end)
  end
end

example_1 = Day1.solve_1(File.read!("data/example_1.txt"))
solution_1 = Day1.solve_1(File.read!("data/input_1.txt"))

example_2 = Day1.solve_2(File.read!("data/example_1.txt"))
solution_2 = Day1.solve_2(File.read!("data/input_1.txt"))

IO.puts("Part 1")
IO.puts("Solution to example: " <> Integer.to_string(example_1))
IO.puts("Solution to problem: " <> Integer.to_string(solution_1))

IO.puts("Part 2")
IO.puts("Solution to example: " <> Integer.to_string(example_2))
IO.puts("Solution to problem: " <> Integer.to_string(solution_2))
