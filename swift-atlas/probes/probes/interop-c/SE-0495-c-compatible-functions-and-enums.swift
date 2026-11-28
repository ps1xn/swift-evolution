// SE-0495: C compatible functions and enums — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0495-cdecl.md
@c
enum ColorCode: CInt {
  case red = 0
  case green = 1
}

@c(probe_add)
func addC(_ a: CInt, _ b: CInt) -> CInt {
  a + b
}
