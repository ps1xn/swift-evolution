// SE-0495: C compatible functions and enums
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0495-cdecl.md
// Implemented in: Swift 6.3
@c func foo() {}

@c(mirrorCName)
func mirror(value: CInt) -> CInt { return value }
