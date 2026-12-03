defmodule Mix.Tasks.Day do
  use Mix.Task

  @shortdoc "Run an AoC day: mix day 1 [part]"

  @impl true
  def run(args) do
    Mix.Task.run("compile")

    {day, parts} =
      case args do
        [day] -> {day, [1, 2]}
        [day, part] -> {day, [String.to_integer(part)]}
      end

    padded = String.pad_leading(day, 2, "0")
    mod = Module.concat(["Day#{padded}"])
    input = mod.parse("data/day#{padded}/input.txt")

    for part <- parts do
      {us, result} = :timer.tc(fn -> apply(mod, :"part#{part}", [input]) end)
      IO.puts("Part #{part}: #{inspect(result)}  (#{Float.round(us / 1000, 2)} ms)")
    end
  end
end
