import ArgumentParser
import Foundation

struct Day02: AdventDay {
  static let configuration = CommandConfiguration(commandName: "day02")

  @Argument() var inputFile: String

  func findDistance(a: Character, b: Character) -> Int {
    let waypoints = "roygbv"

    let posA = waypoints.firstIndex(of: a)!
    let posB = waypoints.firstIndex(of: b)!

    let distance = waypoints.distance(from: posA, to: posB)

    return distance >= 1 ? distance : 6 + distance
  }

  func part1(input: String) -> Int {
    input.reduce(
      (0, Character("r")),
      { (lastResult, nextPosition) in
        let (distance, currentPosition) = lastResult

        let travel = findDistance(a: currentPosition, b: nextPosition)

        return (distance + travel, nextPosition)
      }
    ).0
  }

  func findNextPosition(current: Character, map: [Character: Int]) -> (
    (Character, [Character: Int])?
  ) {
    let options = [
      Character("r"): "rvbgyo",
      Character("o"): "orvbgy",
      Character("y"): "yorvbg",
      Character("g"): "gyorvb",
      Character("b"): "bgyorv",
      Character("v"): "vbgyor",
    ]

    let nextPosition = options[current]!.first(where: { (map[$0] ?? 0) != 0 })

    if let nextPosition {
      var newMap = map
      newMap[nextPosition] = map[nextPosition]! - 1
      return (nextPosition, newMap)
    }

    return nil
  }

  func part2(input: String) -> Int {
    let map = input.reduce(
      [Character: Int](),
      { acc, character in
        var acc = acc
        acc[character] = (acc[character] ?? 0) + 1
        return acc
      })

    return input.reduce(
      (0, Character("r"), map),
      { (lastResult, _) in
        let (distance, currentPosition, lastMap) = lastResult

        let (nextPosition, nextMap) = findNextPosition(current: currentPosition, map: lastMap)!

        let travel = findDistance(a: currentPosition, b: nextPosition)

        return (distance + travel, nextPosition, nextMap)
      }
    ).0

  }
}
