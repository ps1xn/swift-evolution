// SE-0484: Allow Additional Arguments to `@dynamicMemberLookup` Subscripts
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0484-allow-additional-args-to-dynamicmemberlookup-subscripts.md
// Implemented in: Swift 6.5
let _ = x.member
x.member = 42
ƒ(&x.member)
