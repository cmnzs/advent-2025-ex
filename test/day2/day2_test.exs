defmodule Day2Test do
  use ExUnit.Case

  describe "part 1" do
    test "sample" do
      assert Day2.part1(Day2.parseFile("./lib/day2/sample.txt")) == 1_227_775_554
    end

    test "full input" do
      assert Day2.part1(Day2.parseFile("./lib/day2/input.txt")) == 18_595_663_903
    end
  end

  describe "invalid numbers" do
    test "is_invalid" do
      assert Day2.isInvalid(11)
      assert Day2.isInvalid(22)
      assert Day2.isInvalid(99)
      assert Day2.isInvalid(1010)
      assert Day2.isInvalid(1_188_511_885)
      assert Day2.isInvalid(222_222)
      assert Day2.isInvalid(446_446)
      assert Day2.isInvalid(38_593_859)
    end

    test "process_ranges" do
      # 11-22 has two invalid IDs, 11 and 22.
      # 95-115 has one invalid ID, 99.
      # 998-1012 has one invalid ID, 1010.
      # 1188511880-1188511890 has one invalid ID, 1188511885.
      # 222220-222224 has one invalid ID, 222222.
      # 1698522-1698528 contains no invalid IDs.
      # 446443-446449 has one invalid ID, 446446.
      # 38593856-38593862 has one invalid ID, 38593859.
      assert Day2.processRange({11, 22}) == [11, 22]
    end
  end
end
