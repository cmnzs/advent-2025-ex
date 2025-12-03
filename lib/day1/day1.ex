defmodule Day1 do
  def parseFile(path) do
    File.read!(path)
    |> String.split("\n", trim: true)
    |> Enum.map(fn
      "L" <> num -> {:left, String.to_integer(num)}
      "R" <> num -> {:right, String.to_integer(num)}
    end)
  end

  def part1(items) do
    ret =
      items
      |> Enum.map(fn line ->
        case line do
          {:left, steps} ->
            -steps

          {:right, steps} ->
            steps
        end
      end)
      |> Enum.reduce(
        %{currentPosition: 50, atZeroCount: 0, crossedZeroCount: 0},
        fn delta, state ->
          newPosition = state.currentPosition + delta
          clampedPosition = clampRange(newPosition)

          atZero =
            if clampedPosition == 0 do
              1
            else
              0
            end

          ret = %{
            currentPosition: clampedPosition,
            atZeroCount: state.atZeroCount + atZero
          }

          ret
        end
      )

    ret.atZeroCount
  end

  def part2(items) do
    final =
      items
      |> Enum.map(fn line ->
        case line do
          {:left, steps} ->
            -steps

          {:right, steps} ->
            steps
        end
      end)
      |> Enum.reduce(
        %{currentPosition: 50, atZeroCount: 0, crossedZeroCount: 0},
        fn delta, state ->
          newPosition = state.currentPosition + delta
          clampedPosition = clampRange(newPosition)

          crossCount = countCrossings(state.currentPosition, delta)

          atZero =
            if clampedPosition == 0 do
              1
            else
              0
            end

          ret = %{
            currentPosition: clampedPosition,
            atZeroCount: state.atZeroCount + atZero,
            crossedZeroCount: state.crossedZeroCount + crossCount
          }

          ret
        end
      )

    final.crossedZeroCount
  end

  def countCrossings(currentPosition, delta) do
    newPosition = currentPosition + delta
    clampedPosition = clampRange(newPosition)

    cross =
      if delta < 0 do
        # we are turning left
        cond do
          # we turned into zero exactly, this isn't a crossing
          newPosition == 0 || newPosition == 100 ->
            0

          # our current position is zero + we are turning by less than the full range
          # therefore no crossing is possible
          currentPosition == 0 && abs(delta) < 100 ->
            0

          # the turning amount is less than our current position
          # therefore no cross is possible
          abs(delta) <= currentPosition ->
            0

          # delta is greater than current position
          # currentPosition + delta < 0
          # aka abs(delta) > currentPosition
          # means that we are turning by more than our current position
          abs(delta) > currentPosition ->
            abs(floor((currentPosition + delta) / 100))
            # if Integer.mod(newPosition, 100) == 0 do
            #   abs(floor((currentPosition + delta) / 100))
            # else
            #   abs(floor((currentPosition + delta) / 100))
            # end
        end
      else
        # we are turning right
        cond do
          # we turned exactly into zero / 100
          # therefore not a crossing
          newPosition == 0 || newPosition == 100 ->
            0

          # we are currently at zero, the turning amount is < total amount
          # therefore not a crossing
          currentPosition == 0 && abs(delta) < 100 ->
            0

          # turning by delta keeps us below crossing threshold
          abs(delta) + currentPosition < 100 ->
            0

          abs(delta) + currentPosition > 100 ->
            if Integer.mod(newPosition, 100) == 0 do
              floor(newPosition / 100) - 1
            else
              floor(newPosition / 100)
            end
        end
      end

    atZero =
      if clampedPosition == 0 do
        1
      else
        0
      end

    # IO.inspect(%{
    #   currentPosition: currentPosition,
    #   delta: delta,
    #   cross: cross,
    #   atZero: atZero,
    #   newPosition: newPosition,
    #   clampedPosition: clampedPosition
    # })

    cross + atZero
  end

  def clampRange(newPosition) do
    Integer.mod(newPosition, 100)
  end
end
