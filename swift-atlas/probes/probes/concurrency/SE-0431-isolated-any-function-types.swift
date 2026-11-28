// SE-0431: `@isolated(any)` Function Types — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0431-isolated-any-functions.md
func invoke(_ op: @isolated(any) () -> Int) async -> (Bool, Int) {
  let hasIsolation = op.isolation != nil
  let result = await op()
  return (hasIsolation, result)
}
