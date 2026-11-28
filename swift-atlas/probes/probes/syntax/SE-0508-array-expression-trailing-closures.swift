// SE-0508: Array expression trailing closures — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0508-array-expression-trailing-closures.md
extension Array {
  init(build: () -> [Element]) {
    self = build()
  }
}

let numbers = [Int] {
  [1, 2, 3]
}
