// SE-0497: Controlling function definition visibility in clients — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0497-definition-visibility.md
@export(interface)
public func exportedInterface(_ x: Int) -> Int {
  x + 1
}

@export(implementation)
public func exportedImplementation(_ x: Int) -> Int {
  exportedInterface(x) * 2
}
