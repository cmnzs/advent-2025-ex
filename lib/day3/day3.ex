defmodule Day3 do
  def parseFile(path) do
    File.read!(path)
    |> String.trim()
    |> String.split("\n", trim: true)
    |> Enum.flat_map(fn line ->
      String.split(line)
      |> Enum.map(&String.to_integer/1)
    end)
  end

  def part1(lines) do
    lines
    |> Enum.map(&brute/1)
    |> Enum.sum()
  end

  def calculate_joltage(line) when is_binary(line) do
    line
    |> String.split("", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> calculate_joltage()
  end

  def calculate_joltage(line) when is_integer(line) do
    Integer.to_string(line)
    |> String.split("", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> calculate_joltage()
  end

  def calculate_joltage(line) do
    [h | tail] = line
    process(tail, {h, 0})
  end

  def brute(line) when is_integer(line) do
    Integer.to_string(line)
    |> String.split("", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> brute()
  end

  def brute(items) when is_binary(items) do
    items
    |> String.split("", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> brute()
  end

  def brute(items) do
    l = Enum.with_index(items)

    pairs =
      for {x, i} <- l, {y, j} <- l, i != j && i < j do
        {x, y}
      end

    Enum.max_by(pairs, &calc(&1))
    |> calc()
  end

  def process(items, best_pair) do
    # IO.inspect({items, best_pair}, [{:charlists, :as_lists}, {:label, "init"}])

    if length(items) == 0 do
      # reached end of list
      calc(best_pair)
    else
      {first, second} = best_pair
      [h | tail] = items

      if h > first and length(tail) > 0 do
        # pick the new number as first of pair
        process(tail, {h, 0})
      else
        # process second part of pair
        if h > second do
          process(tail, {first, h})
        else
          # current pair is best pair
          process(tail, best_pair)
        end
      end
    end
  end

  def calc({first, second}) do
    if second == 0 || first == 0 do
      raise ArgumentError,
        message: "should never be zero"
    end

    String.to_integer("#{first}#{second}")
  end

  # def part2(items) do
  #   items
  #   |> Enum.flat_map(&processRange2/1)
  #   |> Enum.sum()
  # end
end
