import Testing

@testable import aoc_2026

@Suite("Day 01 Tests")
struct Day01Tests {

  let exampleInput = """
    """

  @Test func part1() async throws {
    let result = Day01().part1(input: exampleInput)

    #expect(result == 0)
  }

  @Test func part2() async throws {
    let result = Day01().part2(input: exampleInput)

    #expect(result == 0)
  }
}
