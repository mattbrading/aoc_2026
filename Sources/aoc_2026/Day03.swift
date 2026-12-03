import ArgumentParser
import Collections
import Foundation

struct Day03: AdventDay {
  static let configuration = CommandConfiguration(commandName: "day03")

  @Argument() var inputFile: String

  private struct Tree: Hashable {
    let row: Int
    let col: Int
  }

  private func parseInput(input: String) -> [[Tree]] {
    input.split(separator: "\n").enumerated().map({ rowIdx, line in
      line.enumerated().compactMap({ colIdx, char in
        char == "#" ? Tree(row: rowIdx, col: colIdx) : nil
      })
    })
  }

  func part1(input: String) -> Int {
    let trees = parseInput(input: input)

    var squares = 0

    trees.enumerated().forEach({ rowIdx, line in
      line.enumerated().forEach({ idx, treeA in
        line[line.index(after: idx)...].forEach({ treeB in
          let sideLength = treeB.col - treeA.col

          let bottomRow = trees.index(rowIdx, offsetBy: sideLength)

          if trees.indices.contains(bottomRow)
            && trees[bottomRow].contains(Tree(row: bottomRow, col: treeA.col))
            && trees[bottomRow].contains(Tree(row: bottomRow, col: treeB.col))
          {
            squares += 1
          }
        })
      })
    })

    return squares
  }

  func part2(input: String) -> Int {
    let trees = parseInput(input: input)

    let flatTrees = OrderedSet(trees.flatMap({ $0 }))

    var squares = 0

    flatTrees.enumerated().forEach({ idx, tree in
      let nextIdx = flatTrees.index(after: idx)
      let neighbours = flatTrees[nextIdx...]

      neighbours.forEach({ neighour in
        let dx = neighour.col - tree.col
        let dy = neighour.row - tree.row

        let a = Tree(row: tree.row + dx, col: tree.col - dy)
        let b = Tree(row: tree.row + dx + dy, col: tree.col + dx - dy)

        if neighbours.contains(a) && neighbours.contains(b) {
          squares += 1
        }

      })

    })

    return squares
  }
}
