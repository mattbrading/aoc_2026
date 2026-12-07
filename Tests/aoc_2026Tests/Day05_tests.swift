import Testing

@testable import aoc_2026

@Suite("Day 05 Tests")
struct Day05Tests {

  let exampleInput = """
    [9] [*9] [/2] [1->9] [oct] [bksp]
    """

  @Test func part1() async throws {
    let result = Day05().part1(input: exampleInput)

    #expect(result == 4268)
  }

  @Test(
    "individual buttons",
    arguments: [
      (123, "[oct]", 173),
      (26, "[bksp]", 2),
      (2, "[bksp]", 0),
      (0, "[bksp]", 0),
      (101, "[1->8]", 808),
      (0, "[1]", 1),
      (12, "[3]", 123),
      (0, "[*11]", 0),
      (123, "[*11]", 1353),
      (118, "[/7]", 16),
      (16, "[/7]", 2),
    ])
  func testIndividualButtons(_ startDisp: Int, button: String, endDisp: Int) {
    let result = Day05().applyButton(display: startDisp, button: Day05.Button.from(button[...]))
    #expect(result == endDisp)
  }

  @Test func part2() async throws {
    let result = Day05().part2(input: exampleInput)
    #expect(result == 35_332_647)
  }
}
