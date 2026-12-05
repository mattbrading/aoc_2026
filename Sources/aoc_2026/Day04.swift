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

  func part1(input: String) -> Int {
    input.split(separator: "\n").reduce(
      0,
      { total, line in
        let lineArr: [Character] = line.map { $0 }
        for i: Int in 1...line.count {
          if validRepeat(line: lineArr, freq: i) {
            return total + i
          }
        }
        print("No Match!!")
        return total
      })
  }

  func part2(input: String) -> Int {
    0
  }
}
