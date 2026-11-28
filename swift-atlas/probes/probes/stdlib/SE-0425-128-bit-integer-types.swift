// SE-0425: 128-bit Integer Types — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0425-int128.md
func use128() -> (Int128, UInt128) {
  let signed: Int128 = -1_000_000_000_000_000_000_000
  let unsigned: UInt128 = 1_000_000_000_000_000_000_000
  return (signed + 1, unsigned + 1)
}
