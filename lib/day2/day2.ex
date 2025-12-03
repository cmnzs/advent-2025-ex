defmodule Day2 do
  def parseFile(path) do
    File.read!(path)
    |> String.split("\n", trim: true)
    |> Enum.map(fn
      "L" <> num -> {:left, String.to_integer(num)}
      "R" <> num -> {:right, String.to_integer(num)}
    end)
  end

  def part1(_items) do
  end

  def part2(_items) do
  end
end
