import Testing

@testable import aoc_2026

@Suite("Day 02 Tests")
struct Day02Tests {

  @Test(
    "part1",
    arguments: [
      ("roygbv", 11),
      ("vbgyor", 30),
      ("vvvvvv", 35),
    ])
  func part1(_ input: String, expected: Int) async throws {
    let result = Day02().part1(input: input)

    #expect(result == expected)
  }

  @Test(
    "part2",
    arguments: [
      ("vrvbvg", 33),
      ("groovyyoyo", 55),
      ("roygbvroygbvroygbv", 103),
    ])
  func part2(_ input: String, expected: Int) async throws {
    let result = Day02().part2(input: input)

    #expect(result == expected)
  }
}
