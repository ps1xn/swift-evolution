// SE-0520: Discardable result use in Task initializers
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0520-discardableresult-task-initializers.md
// Implemented in: Swift 6.4
Task { // no warning
  try boom() 
}
print("Yay!")
