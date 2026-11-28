// SE-0524: Add `withTemporaryAllocation` using `Output(Raw)Span`
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0524-span-temporary-allocation.md
// Implemented in: Swift 6.4
let capacity = 42
let result = try withTemporaryAllocation(
  of: Float.self,
  capacity: capacity
) { output -> Int in
  for i in 0..<capacity {
      output.append(i)
  }

  var mutableSpan = output.mutableSpan
  updateInPlace(&mutableSpan)

  return aggregate(output.span)

  // `OutputSpan` passed to this closure is deinitialized and deallocated
  // by `withTemporaryAllocation` after the closure returns
}
