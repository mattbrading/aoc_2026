import Testing

@testable import aoc_2026

@Suite("Day 01 Tests")
struct Day01Tests {

  let exampleInput = """
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    """

  @Test func part1() async throws {
    let result = Day01().part1(input: exampleInput)

    #expect(result == 186276)
  }

  @Test func part2() async throws {
    let result = Day01().part2(input: exampleInput)

    #expect(result == 193050)
  }
}
