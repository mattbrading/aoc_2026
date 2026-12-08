import ArgumentParser
import Foundation

struct Day07: AdventDay {
  static let configuration = CommandConfiguration(commandName: "day07")

  @Argument() var inputFile: String

  enum Instruction {
    case at(Int, Int)
    case from(Substring, Int, Int)
    case between(Substring, Substring)

    static func parse(_ input: Substring) -> Self? {
      if let m = input.firstMatch(of: /at (?'x'[0-9]+),(?'y'[0-9]+)/) {
        return .at(Int(m.x)!, Int(m.y)!)
      }

      if let m = input.firstMatch(of: /(?'x'[-+][0-9]+),(?'y'[-+][0-9]+) from (?'n'[A-Z]+)/) {
        return .from(m.n, Int(m.x)!, Int(m.y)!)
      }

      if let m = input.firstMatch(of: /between (?'a'[A-Z]+) and (?'b'[A-Z]+)/) {
        return .between(m.a, m.b)
      }

      return nil
    }

  }

  func part1(input: String) -> String {

    var instructions = [Substring: Instruction]()

    input.enumerateLines(invoking: { line, _ in
      let split = line.split(separator: " is ")
      instructions[split.first!] = Instruction.parse(split.last!)!
    })

    var queue: [Substring] = ["SHOVEL"]
    var found = [Substring: (Int, Int)]()

    while !queue.isEmpty {
      let consider = queue.popLast()!

      let instruction = instructions[consider]!

      switch instruction {
      case .at(let x, let y):
        found[consider] = (x, y)
      case .from(let a, let dx, let dy):
        if let a = found[a] {
          found[consider] = (a.0 + dx, a.1 + dy)
        } else {
          queue.append(contentsOf: [consider, a])
        }
      case .between(let a, let b):
        let aPos = found[a]
        let bPos = found[b]

        if aPos != nil && bPos != nil {
          found[consider] = (
            (aPos!.0 + bPos!.0) / 2,
            (aPos!.1 + bPos!.1) / 2,
          )
        } else {
          queue.append(consider)
          if aPos == nil {
            queue.append(a)
          }
          if bPos == nil {
            queue.append(b)
          }
        }
      }
    }

    let shovel = found["SHOVEL"]!

    return "\(shovel.0),\(shovel.1)"
  }

  func part2(input: String) -> Int {
    0
  }
}
