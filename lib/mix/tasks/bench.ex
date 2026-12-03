defmodule Mix.Tasks.Bench do
  use Mix.Task

  @shortdoc "Benchmark an AoC day: mix bench 1"

  @impl true
  def run([day]) do
    Mix.Task.run("compile")

    padded = String.pad_leading(day, 2, "0")
    mod = Module.concat(["Day#{padded}"])
    path = "data/day#{padded}/input.txt"
    input = mod.parse(path)

    Benchee.run(
      %{
        "parse" => fn -> mod.parse(path) end,
        "part 1" => fn -> mod.part1(input) end,
        "part 2" => fn -> mod.part2(input) end
      },
      warmup: 1,
      time: 3,
      memory_time: 1
    )
  end
end
