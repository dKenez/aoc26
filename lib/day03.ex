defmodule Day03 do
  def parse(path) do
    path
    |> File.read!()
    |> String.trim()
    |> String.split("\n", trim: true)
    |> Enum.map(&parse_line/1)
  end

  def parse_line(line) do
    line
    |> String.trim()
    |> String.split("", trim: true)
    |> Enum.map(fn x -> (x == "#" && 1) || 0 end)
  end

  def part1(input) do
    input
    |> Enum.map(fn row ->
      row
      |> Enum.with_index()
      |> Enum.filter(fn {v, _} ->
        v == 1
      end)
      |> Enum.map(fn {_, col_i} ->
        col_i
      end)
    end)
    |> count_squares()
  end

  def count_squares(corner_indices) do
    corner_indices
    |> Enum.with_index()
    |> Enum.reduce(
      0,
      fn {row, row_i}, acc_row ->
        square_corner_count =
          row
          |> Enum.reduce(
            0,
            fn left, acc ->
              found_squares =
                row
                |> Enum.filter(fn x -> x > left end)
                |> Enum.reduce(
                  0,
                  fn right, inner_acc ->
                    bot_row = corner_indices |> Enum.at(row_i + right - left, [])

                    found_corners =
                      Enum.all?(
                        [
                          bot_row |> Enum.count(&(&1 == left)),
                          bot_row |> Enum.count(&(&1 == right))
                        ],
                        fn v -> v == 1 end
                      )

                    (found_corners && inner_acc + 1) || inner_acc
                  end
                )

              acc + found_squares
            end
          )

        square_corner_count + acc_row
      end
    )
  end

  def part2(input) do
    pc =
      input
      |> build_point_cloud()

    # IO.inspect(pc, label: "point cloud")

    pc
    |> Enum.reduce(0, fn point, outer_sum ->
      candidate_points =
        pc
        |> Enum.reject(fn cp ->
          elem(cp, 0) < elem(point, 0) ||
            (elem(cp, 0) == elem(point, 0) && elem(cp, 1) <= elem(point, 1))
        end)

      a =
        candidate_points
        |> Enum.reduce(0, fn cp, sum ->
          (forms_square(point, cp, candidate_points) && sum + 1) || sum
        end)

      # IO.inspect(a, label: "a")

      outer_sum + a
    end)
  end

  def build_point_cloud(input) do
    input
    |> Enum.with_index()
    |> Enum.map(fn {row, row_i} ->
      row
      |> Enum.with_index()
      |> Enum.filter(fn {v, _} ->
        v == 1
      end)
      |> Enum.map(fn {_, col_i} ->
        {row_i, col_i}
      end)
    end)
    |> List.flatten()
  end

  def add_vec(v1, v2) do
    {elem(v1, 0) + elem(v2, 0), elem(v1, 1) + elem(v2, 1)}
  end

  def forms_square(p1, p2, candidate_points) do
    dr = elem(p2, 0) - elem(p1, 0)
    dc = elem(p2, 1) - elem(p1, 1)

    # IO.inspect({dr, dc}, label: "diffs")
    # IO.inspect(p2, label: "p2")
    # IO.inspect({dc, -dr}, label: "dv")
    # IO.inspect(add_vec(p2, {dc, -dr}), label: "looking for")
    p3 = Enum.find(candidate_points, false, fn x -> x == add_vec(p2, {dc, -dr}) end)
    p4 = Enum.find(candidate_points, false, fn x -> x == add_vec(p1, {dc, -dr}) end)
    # IO.inspect(p3 , label: "p3")
    # IO.inspect(p4, label: "p4")
    # IO.inspect(p3 && p4, label: "found square")
    p3 && p4
  end
end
