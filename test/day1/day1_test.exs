defmodule Day1Test do
  use ExUnit.Case

  describe "part 1" do
    test "sample" do
      assert Day1.part1(Day1.parseFile("./lib/day1/sample.txt")) == 3
    end

    test "full input" do
      assert Day1.part1(Day1.parseFile("./lib/day1/input.txt")) == 1135
    end
  end

  describe "part2" do
    test "sample" do
      assert Day1.part2(Day1.parseFile("./lib/day1/sample.txt")) == 6
    end

    # @tag :skip
    test "full input" do
      # Wrong: 6569 too high
      # Wrong: 6784 too high
      # 6680 ?
      # 5545?
      assert Day1.part2(Day1.parseFile("./lib/day1/input.txt")) == 6558
    end
  end

  describe "clamp range" do
    test "ranges of values" do
      assert Day1.clampRange(0 - 1) == 99
      assert Day1.clampRange(0 - 1000) == 0
      assert Day1.clampRange(0 + 1) == 1
    end
  end

  describe "count crossings" do
    test "sample" do
      assert Day1.countCrossings(50, -68) == 1
      assert Day1.countCrossings(82, -30) == 0
      assert Day1.countCrossings(82, -30) == 0
      assert Day1.countCrossings(52, 48) == 1
      assert Day1.countCrossings(0, -5) == 0
      assert Day1.countCrossings(95, 60) == 1
      assert Day1.countCrossings(55, -55) == 1
      assert Day1.countCrossings(0, -1) == 0
      assert Day1.countCrossings(99, -99) == 1
      assert Day1.countCrossings(0, 14) == 0
      assert Day1.countCrossings(14, -82) == 1
    end

    test "left turn" do
      assert Day1.countCrossings(0, -1) == 0
      assert Day1.countCrossings(0, -1) == 0
      assert Day1.countCrossings(0, -99) == 0
      assert Day1.countCrossings(0, -100) == 1
      assert Day1.countCrossings(0, -101) == 1
      assert Day1.countCrossings(5, -6) == 1
      assert Day1.countCrossings(5, -104) == 1
      assert Day1.countCrossings(5, -105) == 2
      assert Day1.countCrossings(5, -205) == 3
      assert Day1.countCrossings(50, -1050) == 11
      assert Day1.countCrossings(50, -1049) == 10

      assert Day1.countCrossings(5, -106) == 2
      assert Day1.countCrossings(5, -206) == 3
      assert Day1.countCrossings(5, -207) == 3
      assert Day1.countCrossings(99, -99) == 1
      assert Day1.countCrossings(99, -101) == 1
    end

    test "right turn" do
      assert Day1.countCrossings(99, 1000) == 10
      assert Day1.countCrossings(99, 1001) == 11
      assert Day1.countCrossings(0, 1000) == 10
      assert Day1.countCrossings(30, 540) == 5
      assert Day1.countCrossings(0, 150) == 1
      assert Day1.countCrossings(50, 150) == 2
      assert Day1.countCrossings(0, 100) == 1
      assert Day1.countCrossings(5, 6) == 0
      assert Day1.countCrossings(99, 1) == 1
      assert Day1.countCrossings(99, 2) == 1
    end
  end
end
