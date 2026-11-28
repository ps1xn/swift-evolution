// SE-0476: Controlling the ABI of a function, initializer, property, or subscript
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0476-abi-attr.md
// Implemented in: Swift 6.2
// `T` must be `Sendable`
func fn<T: Sendable>(_: T) {}

// `T` parameter must be `sending`
func fn<T>(_: borrowing sending T) {}   // note: 'borrowing sending' is currently banned,
                                        // pending a decision on whether it should have the
                                        // meaning we want it to have here
