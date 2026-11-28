// SE-0507: Borrow and Mutate Accessors — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0507-borrow-accessors.md
struct Holder<Element: ~Copyable>: ~Copyable {
  var _element: Element
  var element: Element {
    borrow { return _element }
    mutate { return &_element }
  }
}

func bump(_ h: inout Holder<Int>) -> Int {
  h.element += 1
  return h.element
}
