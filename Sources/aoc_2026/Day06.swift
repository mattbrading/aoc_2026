import ArgumentParser
import Foundation

// 1519 is too high

struct Day06: AdventDay {
  static let configuration = CommandConfiguration(commandName: "day06")

  @Argument() var inputFile: String

  func parseNodes(input: String) -> [Int: Set<Int>] {
    var map = [Int: Set<Int>]()

    input.enumerateLines(invoking: { line, _ in
      let split = line.split(separator: "-")
      let node = Int(split.first!)!

      map[node] = map[node] ?? Set()

      split.last!
        .split(separator: ",")
        .forEach { neighbour in
          let neighbour = Int(String(neighbour))!

          map[node]!.insert(neighbour)

          map[neighbour] = map[neighbour] ?? Set()
          map[neighbour]!.insert(node)
        }
    })

    return map
  }

  func part1(input: String) -> Int {
    let nodes = parseNodes(input: input)

    let corners = nodes.filter({ _, neighbours in neighbours.count == 2 }).keys
    let edges = nodes.filter({ _, neighbours in neighbours.count == 3 }).keys

    let size = edges.count / 4 + 2

    var grid = Array(repeating: [Int](repeating: 0, count: size), count: size)

    let firstCorner = corners.first!
    var visited = Set([firstCorner])

    func findSide(start: Int, maxLength: Int = size) -> [Int] {
      (1..<maxLength).reduce(
        [start],
        { result, _ in
          let last = result.last!
          let nextOptions = nodes[last]!
            .subtracting(visited)

          let next =
            nextOptions.intersection(edges).first
            ?? nextOptions.intersection(corners).first!
          visited.insert(next)
          return result + [next]
        })
    }

    let top = findSide(start: firstCorner)
    let right = findSide(start: firstCorner)
    let bottom = findSide(start: right.last!)
    let left = findSide(start: top.last!, maxLength: size - 1)

    grid[0] = top
    grid[size - 1] = bottom
    right.enumerated().forEach { i, v in grid[i][0] = v }
    left.enumerated().forEach { i, v in grid[i][size - 1] = v }

    grid.enumerated().forEach({ rowIdx, row in
      row.enumerated().forEach({ colIdx, col in
        if col == 0 {
          let above = grid[rowIdx - 1][colIdx]
          let left = grid[rowIdx][colIdx - 1]

          let value =
            nodes[above]!
            .intersection(nodes[left]!)
            .subtracting(visited)
            .first!

          visited.insert(value)
          grid[rowIdx][colIdx] = value
        }
      })
    })

    let midpoint = size / 2
    return grid[midpoint][midpoint]
  }

  func part2(input: String) -> Int {
    0
  }
}
