import ArgumentParser
import Foundation

struct Day05: AdventDay {
  static let configuration = CommandConfiguration(commandName: "day05")

  @Argument() var inputFile: String

  enum Button {
    case oct
    case bksp
    case append(Substring)
    case multiply(Int)
    case divide(Int)
    case replace(Substring, Substring)

    static func from(_ input: Substring) -> Button {
      let buttonRegex =
        /^\[(?'a'[0-9]*)(?'cmd'(?:\*|\/|oct|bksp|->)?)(?'b'[0-9]*)\]$/

      let match = input.firstMatch(of: buttonRegex)!

      let btn: Button? =
        switch match.cmd {
        case "oct":
          .oct
        case "bksp":
          .bksp
        case "*":
          .multiply(Int(match.b)!)
        case "/":
          .divide(Int(match.b)!)
        case "->":
          .replace(match.a, match.b)
        case "":
          .append(match.a)
        default:
          nil
        }

      return btn!
    }
  }

  func backspace(input: String) -> String {
    if input.count == 1 {
      return "0"
    }
    var out = input
    out.removeLast()
    return out
  }

  func applyButton(display: Int, button: Button) -> Int {

    let dispStr = String(display)

    return switch button {
    case .oct:
      Int(String(display, radix: 8))!
    case .bksp:
      Int(backspace(input: dispStr))!
    case .multiply(let n):
      display * n
    case .divide(let n):
      display / n
    case .replace(let a, let b):
      Int(dispStr.replacing(a, with: b))!
    case .append(let n):
      display == 0 ? Int(n)! : Int(dispStr + n)!
    }
  }

  func part1(input: String) -> Int {
    let buttons =
      input
      .split(separator: " ")
      .map { Button.from($0) }

    var visited = [0: 0]

    func nextValues(display: Int = 0, depth: Int = 1) {
      if depth > 3 { return }

      for button in buttons {
        let next = applyButton(display: display, button: button)
        if let highestDepth = visited[next] {
          if highestDepth <= depth {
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
    let buttons =
      input
      .split(separator: " ")
      .map { Button.from($0) }

    var visited = Set([0])

    func nextValues(displays: Set<Int>) {
      var nextDisplays = Set<Int>()

      displays.forEach { display in
        buttons.forEach { button in
          let nextDisplay = applyButton(display: display, button: button)

          if String(nextDisplay).count <= 4 {
            if !visited.contains(nextDisplay) {
              visited.insert(nextDisplay)
              nextDisplays.insert(nextDisplay)
            }
          }
        }
      }

      if !nextDisplays.isEmpty {
        nextValues(displays: nextDisplays)
      }
    }

    nextValues(displays: [0])

    return visited.reduce(0, { $0 + $1 })
  }
}
