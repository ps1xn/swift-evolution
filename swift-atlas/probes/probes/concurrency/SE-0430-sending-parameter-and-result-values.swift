// SE-0430: `sending` parameter and result values — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0430-transferring-parameters-and-results.md
class MutableBox {
  var value = 0
}

func transfer(_ box: sending MutableBox) async -> sending MutableBox {
  box
}
