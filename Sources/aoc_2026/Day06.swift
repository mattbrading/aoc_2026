import ArgumentParser
import Foundation

// 1519 is too high

struct Day06: AdventDay {
  typealias Part1Result = Int
  typealias Part2Result = String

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

  func untangleCables(input: String) -> [[Int]] {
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

    return grid
  }

  func part1(input: String) -> Part1Result {
    let grid = untangleCables(input: input)
    let size = grid.first!.count
    let midpoint = size / 2
    return grid[midpoint][midpoint]
  }

  func solvePart2(
    input: String,
    positions: [Int: (Int, Int)] = [1: (47, 30), 2: (29, 59), 3: (56, 35)],
    find: Int = 2026
  ) -> (Int, Int) {
    let grid = untangleCables(input: input)

    let toFind = Set(positions.keys + [find])

    var found = [Int: (Int, Int)]()

    grid.enumerated().forEach({ rowIdx, row in
      row.enumerated().forEach({ colIdx, val in
        if toFind.contains(val) {
          found[val] = (rowIdx, colIdx)
        }
      })
    })

    let edges = [(1, 2), (2, 3), (3, 1)]

    let edgeA = edges.map { a, b in
      let a = positions[a]!
      let b = positions[b]!
      return (b.0 - a.0, b.1 - a.1)
    }.first(where: { dx, dy in abs(dx) != abs(dy) })!

    let edgeB = edges.map { a, b in
      let a = found[a]!
      let b = found[b]!
      return (b.0 - a.0, b.1 - a.1)
    }.first(where: { dx, dy in abs(dx) != abs(dy) })!

    let (posC, cdx, cdy) = edges.map { a, _ in
      let a = found[a]!
      let b = found[find]!
      return (a, b.0 - a.0, b.1 - a.1)
    }.first(where: { _, dx, dy in abs(dx) != abs(dy) })!

    let flipped = abs(edgeA.0) == abs(edgeB.1)

    let fx = edgeB.0 / (flipped ? edgeA.1 : edgeA.0)
    let fy = edgeB.1 / (flipped ? edgeA.0 : edgeA.1)

    let newEdgeC = flipped ? (cdy * fy, cdx * fx) : (cdx * fx, cdy * fy)

    let cId = found.first(where: { _, value in value == posC })!.key
    let fromC = positions[cId]!

    let foundPoint = (fromC.0 + newEdgeC.0, fromC.1 + newEdgeC.1)

    return foundPoint
  }

  func part2(
    input: String
  ) -> Part2Result {
    let (x, y) = solvePart2(input: input)
    return "\(x),\(y)"
  }
}
