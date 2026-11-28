// SE-0432: Borrowing and consuming pattern matching for noncopyable types
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0432-noncopyable-switch.md
// Implemented in: Swift 6.0
enum CopyableEnum {
    case foo(Int)
    case bar(Int, String)
}
