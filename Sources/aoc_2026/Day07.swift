import ArgumentParser
import Foundation
import Subprocess

func invokeZ3(input: String) async throws -> String {
  let result = try await run(
    .name("z3"),
    arguments: ["-in"],
    input: .string(input),
    output: .string(limit: 4096))

  return result.standardOutput!
}
struct Day07: AsyncAdventDay {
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

  func part2(input: String) async -> String {
    var instructions = [(Substring, Instruction)]()
    var locations = Set<Substring>()

    input.enumerateLines(invoking: { line, _ in
      let split = line.split(separator: " is ")
      let instruction = Instruction.parse(split.last!)!
      instructions.append((split.first!, instruction))
      locations.insert(split.first!)

      switch instruction {
      case .from(let a, _, _):
        locations.insert(a)
      case .between(let a, let b):
        locations.insert(a)
        locations.insert(b)
      default:
        break
      }
    })

    var z3Lines = [String]()

    locations.forEach {
      z3Lines.append("(declare-const \($0).x Real)")
      z3Lines.append("(declare-const \($0).y Real)")
    }

    locations.forEach({
      z3Lines.append("(assert (>= \($0).x 0))")
      z3Lines.append("(assert (>= \($0).y 0))")
    })

    instructions.forEach { position, instruction in
      switch instruction {
      case .at(let x, let y):
        z3Lines.append("(assert (= \(position).x \(x)))")
        z3Lines.append("(assert (= \(position).y \(y)))")
      case .from(let a, let dx, let dy):
        let dxStr = dx < 0 ? "(- \(abs(dx)))" : "\(dx)"
        let dyStr = dy < 0 ? "(- \(abs(dy)))" : "\(dy)"
        z3Lines.append("(assert (= \(position).x (+ \(a).x \(dxStr))))")
        z3Lines.append("(assert (= \(position).y (+ \(a).y \(dyStr))))")
      case .between(let a, let b):
        z3Lines.append("(assert (= (* 2 \(position).x) (+ \(a).x \(b).x)))")
        z3Lines.append("(assert (= (* 2 \(position).y) (+ \(a).y \(b).y)))")
      }
    }

    z3Lines.append("(check-sat)")
    z3Lines.append("(get-value (X.x X.y))")

    let z3Input = z3Lines.joined(separator: "\n")

    let z3Result = try! await invokeZ3(input: z3Input)

    let lines = z3Result.components(separatedBy: .newlines)
      .compactMap({ line in
        let match = try! /([0-9]+)\./.firstMatch(in: line)?.output.1
        return match
      })

    return lines.joined(separator: ",")
  }
}
