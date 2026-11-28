// SE-0409: Access-level modifiers on import declarations — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0409-access-level-on-imports.md
internal import Synchronization

internal func makeLock() -> Mutex<Int> {
  Mutex(0)
}
