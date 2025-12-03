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

  def countLeftTurnCrossing(currentPosition, delta) do
    delta_prime = -Integer.mod(abs(delta), 100)
    full_rotations = div(abs(delta - delta_prime), 100)

    newPosition = currentPosition + delta_prime

    cond do
      newPosition > 0 ->
        full_rotations

      newPosition == 0 ->
        if currentPosition == 0 do
          full_rotations
        else
          full_rotations + 1
        end

      newPosition < 0 ->
        cross =
          if currentPosition == 0 do
            0
          else
            abs(floor(newPosition / 100))
          end

        full_rotations + cross

      true ->
        raise ArgumentError,
          message:
            "Invalid position calculation: delta=#{delta}, currentPosition=#{currentPosition}"
    end
  end

  def countRightTurnCrossing(currentPosition, delta) do
    newPosition = currentPosition + delta

    cond do
      newPosition < 100 ->
        0

      newPosition == 100 ->
        1

      newPosition > 100 ->
        floor(newPosition / 100)

      true ->
        # This should never happen, but if it does:
        raise ArgumentError,
          message:
            "Invalid position calculation: delta=#{delta}, currentPosition=#{currentPosition}"
    end
  end

  def countCrossings(currentPosition, delta) do
    if delta < 0 do
      countLeftTurnCrossing(currentPosition, delta)
    else
      countRightTurnCrossing(currentPosition, delta)
    end
  end

  def clampRange(newPosition) do
    Integer.mod(newPosition, 100)
  end
end
