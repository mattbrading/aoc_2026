import ArgumentParser
import Foundation

struct Day01: AdventDay {
  static let configuration = CommandConfiguration(commandName: "day01")

  @Argument() var inputFile: String

  func part1(input: String) -> Int {
    var map: [Int: Int] = [:]

    input.enumerateLines(invoking: { line, _ in
      let number = Int(line)!
      map[number] = (map[number] ?? 0) + 1
    })

    return map.sorted(by: { a, b in
      a.value > b.value
    })
    .map({ $0.key })[..<3]
    .reduce(1) { $0 * $1 }
  }

  func part2(input: String) -> Int {
    0
  }
}
