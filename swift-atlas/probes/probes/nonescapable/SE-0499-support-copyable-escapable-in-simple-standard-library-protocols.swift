// SE-0499: Support ~Copyable, ~Escapable in simple standard library protocols — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0499-support-non-copyable-simple-protocols.md
// Divergencia en Swift 6.4.2: Equatable, Hashable y Comparable aceptan ~Copyable, pero Optional: Equatable/Hashable con Wrapped: ~Copyable y CustomStringConvertible/CustomDebugStringConvertible/TextOutputStream/TextOutputStreamable/LosslessStringConvertible aún requieren Copyable.
struct Token: ~Copyable, Equatable, Hashable, Comparable {
  var id: Int
  static func < (lhs: borrowing Token, rhs: borrowing Token) -> Bool { lhs.id < rhs.id }
}

func check(_ a: borrowing Token, _ b: borrowing Token) -> Bool {
  a == b && a < b
}
