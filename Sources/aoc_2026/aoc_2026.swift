import ArgumentParser

@main
struct AoC2026: AsyncParsableCommand {

    static let configuration = CommandConfiguration(
        commandName: "aoc_2026",
        abstract: "Run AoC 2026",
        subcommands: [
            Day01.self,
            Day02.self,
            Day03.self,
            Day04.self,
            Day05.self,
            Day06.self,
            Day07.self,
            Day08.self,
        ]
    )
}
