import ArgumentParser
import Foundation

struct Day05: AdventDay {
  static let configuration = CommandConfiguration(commandName: "day05")

  @Argument() var inputFile: String

  func backspace(input: String) -> String {
    if input.count == 1 {
      return "0"
    }
    var out = input
    out.removeLast()
    return out
  }

  func applyButton(display: Int, button: String) -> Int {
    let buttonRegex =
      /^\[(?'a'[0-9]*)(?'cmd'(?:\*|\/|oct|bksp|->)?)(?'b'[0-9]*)\]$/

    let dispStr = String(display)

    if let match = button.firstMatch(of: buttonRegex) {
      return switch match.cmd {
      case "oct":
        Int(String(display, radix: 8))!
      case "bksp":
        Int(backspace(input: dispStr))!
      case "*":
        display * Int(match.b)!
      case "/":
        display / Int(match.b)!
      case "->":
        Int(dispStr.replacing(match.a, with: match.b))!
      case "":
        display == 0 ? Int(match.a)! : Int(dispStr + match.a)!
      default:
        0
      }
    }
    return 0
  }

  func part1(input: String) -> Int {
    let buttons =
      input
      .split(separator: " ")
      .map { String($0) }

    var visited = [0: 0]
    var skipped = 0

    func nextValues(display: Int = 0, depth: Int = 1) {
      if depth > 3 { return }

      for button in buttons {
        let next = applyButton(display: display, button: button)
        if let highestDepth = visited[next] {
          if highestDepth <= depth {
            skipped += 1
            continue
          }
        }

        visited[next] = depth

        nextValues(display: next, depth: depth + 1)

      }
    }

    nextValues()

    return visited.keys.reduce(0, { $0 + $1 })
  }

  func part2(input: String) -> Int {
    0
  }
}
