defmodule Day02 do
  def parse(path) do
    path
    |> File.read!()
    |> String.trim()
    |> String.split("", trim: true)
  end

  def find_pos(order) do
    "roygbv"
    |> String.split("", trim: true)
    |> Enum.find_index(fn x -> x == order end)
  end

  def distance_to_next(curr_pos, next_pos) do
    rem(5 + rem(next_pos - curr_pos, 6), 6) + 1
  end

  def dist_calc1(next, acc) do
    next_pos = find_pos(next)

    %{:pos => next_pos, :dist => acc.dist + distance_to_next(acc.pos, next_pos)}
  end

  def part1(input) do
    input
    |> Enum.reduce(%{pos: 0, dist: 0}, &dist_calc1/2)
    |> Map.fetch!(:dist)
  end

  def reverse_pattern(x) do
    order =
      "rvbgyo"
      |> String.graphemes()
      |> Enum.with_index()
      |> Map.new()

    order[x]
  end

  def dist_calc2({next_order, next_count}, acc) do
    next_pos = find_pos(next_order)

    %{
      :pos => next_pos,
      :dist => acc.dist + distance_to_next(acc.pos, next_pos) + (next_count - 1) * 6
    }
  end

  def part2(input) do
    input
    |> Enum.frequencies()
    |> Enum.sort_by(&reverse_pattern(elem(&1, 0)))
    |> Enum.reduce(%{pos: 0, dist: 0}, &dist_calc2/2)
    |> Map.fetch!(:dist)
  end
end
