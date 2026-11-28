// SE-0457: Expose attosecond representation of `Duration` — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0457-duration-attosecond-represenation.md
func roundTrip(_ attos: Int128) -> Int128 {
  let d = Duration(attoseconds: attos)
  return d.attoseconds
}
