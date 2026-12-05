defmodule Day04 do
  def parse(path) do
    path
    |> File.read!()
    |> String.trim()
    |> String.split("\n", trim: true)
  end

  def part1(input) do
    input
    |> Enum.reduce(0, fn broken_barcode, s ->
      pattern_len = broken_barcode |> find_pattern()
      s + pattern_len
    end)
  end

  def part2(input) do
    input
    |> Enum.reduce("", fn s, acc ->
      acc <> s
    end)
    |> find_pattern()
  end

  def find_pattern(broken_barcode) do
    1..String.length(broken_barcode)
    |> Enum.reduce_while(0, fn period, _ ->
      # IO.inspect(label: "check_period")
      # IO.inspect(broken_barcode, label: "broken_barcode")
      period_offset_is_valid = broken_barcode |> check_period(period)
      # IO.inspect(period_offset_is_valid, label: "period_offset_is_valid")

      if !period_offset_is_valid do
        {:cont, 0}
      else
        {:halt, period}
      end
    end)
  end

  def check_period(broken_barcode, period) do
    # IO.inspect(label: "check_period")
    # IO.inspect(period, label: "period")
    1..period
    |> Enum.reduce_while(true, fn offset, acc ->
      period_offset_is_valid = broken_barcode |> check_period_offset(period, offset)

      if period_offset_is_valid do
        {:cont, acc}
      else
        {:halt, false}
      end
    end)

    # |> IO.inspect(label: "finish p")
  end

  def check_period_offset(broken_barcode, period, offset) do
    # IO.inspect(label: "check_period_offset")
    # IO.inspect(period, label: "period")
    # IO.inspect(offset, label: "offset")
    uniq_in_period_offset =
      broken_barcode
      |> String.trim()
      |> String.split("")
      |> Enum.drop(offset)
      |> Enum.take_every(period)
      |> Enum.reject(fn x -> x == "?" || x == "" end)
      |> Enum.uniq()

    # |> IO.inspect(label: "finish po")

    (uniq_in_period_offset |> Enum.count() < 2 && true) || false
  end
end
