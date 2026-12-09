import ArgumentParser
import Foundation

struct Day08: AdventDay {
  static let configuration = CommandConfiguration(commandName: "day08")

  @Argument() var inputFile: String

  func parseInput(input: String) -> (Substring, Int, Int) {
    let match = input.firstMatch(
      of: /.*: (?'seed'.+)\n.*: (?'start'[0-9]+)\n.*: (?'length'[0-9]+)/)!

    return (match.seed, Int(match.start)!, Int(match.length)!)

  }

  func part1(input: String) -> String {
    let (seed, start, length) = parseInput(input: input)
    let minLength = start + length

    var search = String(seed)
    var step = 1

    while search.count < minLength {
      let startIdx = search.index(search.startIndex, offsetBy: step - 1)
      let endIndex = search.index(startIdx, offsetBy: step)
      search.append(contentsOf: search[startIdx..<endIndex].reversed())
      step += 1
    }

    let passwordStart = search.index(search.startIndex, offsetBy: start - 1)
    let passwordEnd = search.index(passwordStart, offsetBy: length)

    return String(search[passwordStart..<passwordEnd])
  }

  func part2(input: String) -> Int {
    0
  }
}
