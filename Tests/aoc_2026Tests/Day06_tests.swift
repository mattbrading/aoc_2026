import Testing

@testable import aoc_2026

@Suite("Day 06 Tests")
struct Day06Tests {

  let exampleInput = """
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """

  @Test func part1() async throws {
    let result = Day06().part1(input: exampleInput)

    #expect(result == 6)
  }

  @Test func part2() async throws {
    let result = Day06().solvePart2(
      input: exampleInput,
      positions: [1: (11, 20), 2: (10, 22), 3: (12, 20)],
      find: 7)

    #expect(result == (12, 22))
  }
}
