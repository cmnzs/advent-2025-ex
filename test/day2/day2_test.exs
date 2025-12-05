defmodule Day2Test do
  use ExUnit.Case

  describe "part 1" do
    test "sample" do
      assert Day2.part1(Day2.parseFile("./lib/day2/sample.txt")) == 1_227_775_554
    end

    test "full input" do
      assert Day2.part1(Day2.parseFile("./lib/day2/input.txt")) == 18_595_663_903
    end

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

  describe "part 2" do
    test "sample" do
      assert Day2.part2(Day2.parseFile("./lib/day2/sample.txt")) == 4_174_379_265
    end

    test "full input" do
      assert Day2.part2(Day2.parseFile("./lib/day2/input.txt")) == 18_595_663_903
    end

    test "get_candidates" do
      assert Day2.get_candidates("11") == ["11"]
      assert Day2.get_candidates("123123123") == ["111111111", "123123123"]
    end

    test "subranges" do
      assert Day2.subranges("11") == ["1"]
      assert Day2.subranges("111") == ["1"]
      assert Day2.subranges("1111") == ["1", "11"]
      assert Day2.subranges("1212") == ["1", "12"]
      assert Day2.subranges("12341234") == ["1", "12", "1234"]
      assert Day2.subranges("123123123") == ["1", "123"]
      assert Day2.subranges("1212121212") == ["1", "12", "12121"]
    end

    test "is_invalid" do
      assert Day2.isInvalid2(11)
      assert Day2.isInvalid2(22)
      assert Day2.isInvalid2(99)
      assert Day2.isInvalid2(1010)
      assert Day2.isInvalid2(1_188_511_885)
      assert Day2.isInvalid2(222_222)
      assert Day2.isInvalid2(446_446)
      assert Day2.isInvalid2(38_593_859)

      assert Day2.isInvalid2(1234_1234)
      assert Day2.isInvalid2(123_123_123)
      assert Day2.isInvalid2(111)
      assert Day2.isInvalid2(999)
      assert Day2.isInvalid2(56_56_56)
      assert Day2.isInvalid2(824_824_824)
      assert Day2.isInvalid2(21_21_21_21_21)
    end
  end
end
