defmodule Day3Test do
  use ExUnit.Case

  describe "part 1" do
    test "sample" do
      assert Day3.parseFile("./lib/day3/sample.txt")
             |> Day3.part1() == 357
    end

    test "full input" do
      # 17135 is too low
      # 17158
      assert Day3.parseFile("./lib/day3/input.txt")
             |> Day3.part1() == 17158
    end

    test "compare brute and joltage" do
      v =
        "5924221412112532222322412262222212314312211272221214222411226252222315242425264213252222222146211223"

      assert Day3.calculate_joltage(v) == Day3.brute(v)

      for x <- Day3.parseFile("./lib/day3/input.txt") do
        assert Day3.calculate_joltage(x) == Day3.brute(x)
      end
    end

    test "calculate joltage" do
      assert Day3.calculate_joltage(987_654_321_111_111) == 98
      assert Day3.calculate_joltage(811_111_111_111_119) == 89
      assert Day3.calculate_joltage(234_234_234_234_278) == 78
      assert Day3.calculate_joltage(818_181_911_112_111) == 92
      assert Day3.calculate_joltage(777) == 77

      assert Day3.calculate_joltage(
               "4123535244222342322334342233754335452333242522124322242423331132232242422443224231234323332243364522"
             ) == 76

      assert Day3.calculate_joltage(
               "2633322623185223292633232342336241353472323432337144252444247533312232433423423228632337331231223633"
             ) == 98

      assert Day3.calculate_joltage(
               "7422233222252253222214221121222522222222216221232324271142242222222225251222323122427715322322522211"
             ) == 77

      assert Day3.calculate_joltage(
               "2222222123222222232282222725322229122222222223312132222222712122322222222213121322522227222222243323"
             ) == 97

      assert Day3.calculate_joltage(911_111_118) == 98
      assert Day3.calculate_joltage(911_111_1189) == 99
      assert Day3.calculate_joltage(111_111_119) == 19
      assert Day3.calculate_joltage(111_111_11191) == 91
      assert Day3.calculate_joltage(9111_111_11191) == 99
    end

    test "brute" do
      assert Day3.brute(987_654_321_111_111) == 98
      assert Day3.brute(811_111_111_111_119) == 89
      assert Day3.brute(234_234_234_234_278) == 78
      assert Day3.brute(818_181_911_112_111) == 92
      assert Day3.brute(777) == 77

      assert Day3.brute(
               "4123535244222342322334342233754335452333242522124322242423331132232242422443224231234323332243364522"
             ) == 76

      assert Day3.brute(
               "2633322623185223292633232342336241353472323432337144252444247533312232433423423228632337331231223633"
             ) == 98

      assert Day3.brute(
               "7422233222252253222214221121222522222222216221232324271142242222222225251222323122427715322322522211"
             ) == 77

      assert Day3.brute(
               "2222222123222222232282222725322229122222222223312132222222712122322222222213121322522227222222243323"
             ) == 97

      assert Day3.brute(911_111_118) == 98
      assert Day3.brute(911_111_1189) == 99
      assert Day3.brute(111_111_119) == 19
      assert Day3.brute(111_111_11191) == 91
      assert Day3.brute(9111_111_11191) == 99
    end
  end

  describe "part 2" do
    test "sample" do
      assert Day3.parseFile("./lib/day3/sample.txt")
             |> Day3.part2() == 3_121_910_778_619
    end

    test "full input" do
      assert Day3.parseFile("./lib/day3/input.txt")
             |> Day3.part2() == 170_449_335_646_486
    end

    test "calc" do
      assert Day3.calc([1, 2, 3]) == 123
    end

    test "p2" do
      assert Day3.p2(
               String.split("987654321111111", "", trim: true)
               |> Enum.map(&String.to_integer/1)
             ) == 987_654_321_111

      assert Day3.p2(
               String.split("811111111111119", "", trim: true)
               |> Enum.map(&String.to_integer/1)
             ) == 811_111_111_119

      assert Day3.p2(
               String.split("234234234234278", "", trim: true)
               |> Enum.map(&String.to_integer/1)
             ) == 434_234_234_278

      assert Day3.p2(
               String.split("818181911112111", "", trim: true)
               |> Enum.map(&String.to_integer/1)
             ) == 888_911_112_111
    end
  end
end
