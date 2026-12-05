import ArgumentParser
import Foundation

// 7874 is the aim

struct Day04: AdventDay {
  static let configuration = CommandConfiguration(commandName: "day04")

  @Argument() var inputFile: String

  func validRepeat(line: [Character], freq: Int) -> Bool {
    (0..<freq).allSatisfy({ startIdx in
      var chars = Set<Character>()
      stride(from: startIdx, to: line.endIndex, by: freq)
        .forEach({ idx in
          if line[idx] != "?" { chars.insert(line[idx]) }
        })
      return chars.count < 2
    })
  }

  func findMinimumInstructions(line: [Character]) -> Int {
    (1...line.count).first(where: { validRepeat(line: line, freq: $0) })!
  }

  func part1(input: String) -> Int {
    input.split(separator: "\n").reduce(
      0,
      { total, line in
        total + findMinimumInstructions(line: line.map { $0 })
      })
  }

  func part2(input: String) -> Int {
    let fullBarcode = input.replacing("\n", with: "")
    return findMinimumInstructions(line: fullBarcode.map { $0 })
  }
}
