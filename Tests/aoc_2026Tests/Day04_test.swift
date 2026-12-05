import Testing

@testable import aoc_2026

@Suite("Day 04 Tests")
struct Day04Tests {

  let exampleInput = """
    rgbrgbrgbr
    ?rv
    o??v???y
    ??bg?v??
    ??b?????
    ???
    """

  @Test func part1() async throws {
    let result = Day04().part1(input: exampleInput)

    #expect(result == 16)
  }

  @Test func part2() async throws {
    let result = Day04().part2(input: exampleInput)

    #expect(result == 0)
  }
}
