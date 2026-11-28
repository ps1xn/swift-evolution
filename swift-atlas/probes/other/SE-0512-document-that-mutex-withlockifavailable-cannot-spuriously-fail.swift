// SE-0512: Document that `Mutex.withLockIfAvailable(_:)` cannot spuriously fail
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0512-withlockifavailable-cannot-spuriously-fail.md
// Implemented in: Swift 6.0
let optionalResult: T? = mutex.withLockIfAvailable { value in ... }
