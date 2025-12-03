defmodule Day2 do
  def parseFile(path) do
    File.read!(path)
    |> String.trim()
    |> String.split(",", trim: true)
    |> Enum.map(fn line ->
      [start, finish] =
        String.split(line, "-", trim: true)
        |> Enum.map(fn x ->
          String.trim(x)
          |> String.to_integer()
        end)

      {start, finish}
    end)
  end

  def part1(items) do
    items
    |> Enum.flat_map(&processRange/1)
    |> Enum.sum()
  end

  def processRange({first, last}) do
    first..last
    |> Enum.filter(&isInvalid/1)
  end

  def isInvalid(item) do
    # is invalid if the number
    # is the same sequence repeated twice
    # e.g. 6565, 55, 123123
    string = "#{item}"
    len = String.length(string)

    if rem(len, 2) == 0 do
      part1 = String.slice(string, 0..(div(len, 2) - 1))
      part2 = String.slice(string, div(len, 2)..len)
      part1 == part2
    else
      false
    end
  end

  def part2(_items) do
  end
end
