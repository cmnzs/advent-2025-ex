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

  def part2(lines) do
    lines
    |> Enum.map(&p2/1)
    |> Enum.sum()
  end

  def p2(line) when is_number(line) do
    Integer.to_string(line)
    |> String.split("", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> p2()
  end

  # def p2(line) when is_binary(line) do
  #   line
  #   |> String.split("", trim: true)
  #   |> Enum.map(&String.to_integer/1)
  #   |> p2()
  # end

  def p2(line) do
    [h | tail] = line

    p2(tail, [h])
  end

  def p2(line, batts) do
    if length(line) == 0 do
      calc(batts)
    else
      [h | tail] = line

      cond do
        length(batts) < 12 ->
          p2(tail, batts ++ [h])

        length(batts) == 12 ->
          p1 = calc(batts)

          candidates = get_candidates(batts, h)

          best_candidate = Enum.max_by(candidates, &calc/1)

          p2 = calc(best_candidate)

          if p1 > p2 do
            p2(tail, batts)
          else
            p2(tail, best_candidate)
          end

        length(batts) > 12 ->
          raise ArgumentError, message: "batt length too long"

        true ->
          p2(tail, batts)
      end
    end
  end

  def get_candidates(batteries, new_value) do
    for i <- 0..(length(batteries) - 1) do
      List.delete_at(batteries, i) ++ [new_value]
    end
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

  def calc(arg) when is_list(arg) do
    String.to_integer(Enum.join(arg))
  end

  def calc({first, second} = arg) when is_tuple(arg) do
    if second == 0 || first == 0 do
      raise ArgumentError,
        message: "should never be zero"
    end

    String.to_integer("#{first}#{second}")
  end
end
