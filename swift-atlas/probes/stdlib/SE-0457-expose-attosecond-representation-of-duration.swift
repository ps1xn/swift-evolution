// SE-0457: Expose attosecond representation of `Duration`
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0457-duration-attosecond-represenation.md
// Implemented in: Swift 6.2
public struct Duration: Sendable {
  public var _low: UInt64
  public var _high: Int64
  public init(_high: Int64, low: UInt64) { ... }
}
