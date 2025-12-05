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

  def part2(items) do
    items
    |> Enum.flat_map(&processRange2/1)
    |> Enum.sum()
  end

  def processRange({first, last}) do
    first..last
    |> Enum.filter(&isInvalid/1)
  end

  def processRange2({first, last}) do
    first..last
    |> Enum.filter(&isInvalid2/1)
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

  def isInvalid2(item) do
    # is invalid if the number
    # is the same sequence repeated n or more times

    string = "#{item}"

    get_candidates(string)
    |> Enum.any?(&(&1 == string))
  end

  def get_candidates(string) do
    len = String.length(string)

    # Candidates will be at least 2 characters.
    if len > 1 do
      subranges(string)
      |> Enum.map(fn x ->
        n = div(len, String.length(x))
        String.duplicate(x, n)
      end)
    else
      []
    end
  end

  def subranges(item) when is_integer(item) do
    subranges("#{item}")
  end

  @doc """
    Get sub ranges for a string up to the mid point
    the sub range length needs to be divisible by
    the full string

    so e.g. 1212, needs to return 1 or 12
  """
  def subranges(item) do
    len = String.length(item)
    mid = div(len, 2)

    1..mid
    |> Enum.filter(&(rem(len, &1) == 0))
    |> Enum.map(&String.slice(item, 0..(&1 - 1)))
  end
end
