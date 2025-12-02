defmodule Solution do
  def solve do
    lines =
      File.read!("sample.txt")
      |> String.split("\n", trim: true)
      |> Enum.map(fn
        "L" <> num -> {:left, String.to_integer(num)}
        "R" <> num -> {:right, String.to_integer(num)}
      end)

    final =
      Enum.reduce(lines, %{currentPosition: 50, atZeroCount: 0, crossedZeroCount: 0}, fn line,
                                                                                         state ->
        delta =
          case line do
            {:left, steps} ->
              -steps

            {:right, steps} ->
              steps
          end

        newPosition = state.currentPosition + delta
        clampedPosition = clampRange(newPosition)

        crossCount = countCrossings(state.currentPosition, delta)

        atZero =
          if newPosition == 0 do
            1
          else
            0
          end

        ret = %{
          currentPosition: clampedPosition,
          atZeroCount: state.atZeroCount + atZero,
          crossedZeroCount: state.crossedZeroCount + crossCount
        }

        IO.puts(inspect([line, ret]))
        ret
      end)

    IO.puts(inspect(final))
  end

  def countCrossings(currentPosition, delta) do
  end

  def clampRange(newPosition) do
    Integer.mod(newPosition, 100)
  end
end
