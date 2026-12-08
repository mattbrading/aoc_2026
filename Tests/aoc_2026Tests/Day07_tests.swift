import Testing

@testable import aoc_2026

@Suite("Day 07 Tests")
struct Day07Tests {

  let exampleInput = """
    A is at 10606,13707
    B is +17,-161 from A
    C is -91,+60 from D
    E is at 10379,13888
    G is +0,-0 from H
    SHOVEL is between F and C
    F is at 9960,13817
    D is between E and B
    """

  @Test func part1() async throws {
    let result = Day07().part1(input: exampleInput)

    #expect(result == "10185,13797")
  }

  @Test func part2() async throws {
    let result = Day07().part2(input: exampleInput)

    #expect(result == 0)
  }
}
