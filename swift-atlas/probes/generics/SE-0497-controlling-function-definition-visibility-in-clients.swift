// SE-0497: Controlling function definition visibility in clients
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0497-definition-visibility.md
// Implemented in: Swift 6.3
// module A
public func f() { }

// module B
@_implementationOnly internal import A

public func g() {
  f()
}

// module C
import B

func h() {
  g()
}
