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

  func part2(input: String) -> Int {
    0
  }
}
