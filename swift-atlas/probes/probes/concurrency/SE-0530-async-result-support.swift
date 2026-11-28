// SE-0530: Async Result Support — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0530-async-result-support.md
enum FetchError: Error { case failed }

func fetch() async throws(FetchError) -> Int { 42 }

func loadResult() async -> Result<Int, any Error> {
  await Result {
    try await fetch()
  }
}
