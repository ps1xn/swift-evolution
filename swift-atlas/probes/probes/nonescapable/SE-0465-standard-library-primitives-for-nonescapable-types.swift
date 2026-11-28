// SE-0465: Standard Library Primitives for Nonescapable Types — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0465-nonescapable-stdlib-primitives.md
func usePrimitives(_ span: Span<Int>) -> Int {
  let opt: Span<Int>? = Optional(span)
  let res: Result<Span<Int>, Never> = .success(span)
  let size = MemoryLayout<Span<Int>>.size
  extendLifetime(span)
  return (opt?.count ?? 0) + (try! res.get().count) + size
}
