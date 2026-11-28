// SE-0484: Allow Additional Arguments to `@dynamicMemberLookup` Subscripts — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0484-allow-additional-args-to-dynamicmemberlookup-subscripts.md
@dynamicMemberLookup
struct Lookup {
  subscript(dynamicMember key: String, scale: Int = 1) -> Int {
    key.count * scale
  }
}

func readDynamic(_ l: Lookup) -> Int {
  l.hello
}
