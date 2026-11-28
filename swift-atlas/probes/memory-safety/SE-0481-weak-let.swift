// SE-0481: `weak let`
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0481-weak-let.md
// Implemented in: Swift 6.3
final class C: Sendable {}

final class VarUser: Sendable {
    weak var ref1: C? // error: stored property 'ref1' of 'Sendable'-conforming class 'VarUser' is mutable
}
