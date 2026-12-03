import Testing

@testable import aoc_2026

@Suite("Day 03 Tests")
struct Day03Tests {

  @Test(
    "Part 1",
    arguments: [
      (
        """
        #.###
        .##.#
        ##.##
        .#.#.
        .##.#
        """, 1
      ),
      (
        """
        .##..
        .##.#
        .....
        #.##.
        ..##.
        """, 2
      ),
      (
        """
        #.#.#
        .....
        #.#.#
        .....
        #.#.#
        """, 5
      ),
      (
        """
        #####
        #####
        #####
        #####
        #####
        """, 30
      ),
    ])
  func part1(_ input: String, expected: Int) async throws {
    let result = Day03().part1(input: input)

    #expect(result == expected)
  }

  @Test(
    "Part 2",
    arguments: [
      (
        """
        .#...
        ....#
        .....
        #....
        ...#.
        """, 1
      ),
      (
        """
        ..#....
        ....#..
        .#....#
        ...#...
        #....#.
        ..#....
        ....#..
        """, 6
      ),
      (
        """
        #.###
        .##.#
        ##.##
        .#.#.
        .##.#
        """, 5
      ),
      (
        """
        #######
        #######
        #######
        #######
        #######
        #######
        #######
        """, 196
      ),
    ])
  func part2(_ input: String, expected: Int) async throws {
    let result = Day03().part2(input: input)

    #expect(result == expected)
  }
}
