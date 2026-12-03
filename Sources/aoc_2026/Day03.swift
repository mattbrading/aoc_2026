import ArgumentParser
import Foundation

struct Day03: AdventDay {
  static let configuration = CommandConfiguration(commandName: "day03")

  @Argument() var inputFile: String

  func part1(input: String) -> Int {
    let trees = input.split(separator: "\n").map({ line in
      line.enumerated().compactMap({ colIdx, char in char == "#" ? colIdx : nil })
    })

    var squares = 0

    trees.enumerated().forEach({ rowIdx, line in
      line.enumerated().forEach({ idx, colIdx in
        line[line.index(after: idx)...].forEach({ colBIdx in
          let sideLength = colBIdx - colIdx

          let bottomRow = trees.index(rowIdx, offsetBy: sideLength)

          if trees.indices.contains(bottomRow) && trees[bottomRow].contains(colIdx)
            && trees[bottomRow].contains(colBIdx)
          {
            squares += 1
          }
        })
      })
    })

    return squares
  }

  func part2(input: String) -> Int {
    0
  }
}
