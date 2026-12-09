import Testing

@testable import aoc_2026

@Suite("Day 08 Tests")
struct Day08Tests {

  let exampleInput = """
    Seed: abcde
    Password start: 60
    Password length: 8
    """

  @Test func part1() async throws {
    let result = Day08().part1(input: exampleInput)

    #expect(result == "dceacbed")
  }

  @Test func part2() async throws {
    let result = Day08().part2(input: exampleInput)

    #expect(result == 0)
  }
}
