defmodule Day01 do
  def parse(path) do
    path
    |> File.read!()
    |> String.trim()
    |> String.split("\n", trim: true)
  end

  def preprocess(input) do
    input
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
  end

  def postprocess(input) do
    input
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.reduce(1, fn x, acc -> x * acc end)
  end

  def part1(input) do
    input
    |> preprocess
    |> Enum.sort_by(&elem(&1, 1), :desc)
    |> postprocess
  end

  def part2(input) do
    input
    |> preprocess
    |> Enum.sort_by(&elem(&1, 1), :asc)
    |> postprocess
  end
end
