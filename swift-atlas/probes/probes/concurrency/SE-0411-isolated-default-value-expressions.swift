// SE-0411: Isolated default value expressions — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0411-isolated-default-values.md
@MainActor func makeDefault() -> Int { 1 }

@MainActor func consume(_ value: Int = makeDefault()) -> Int {
  value
}

func caller() async -> Int {
  await consume()
}
