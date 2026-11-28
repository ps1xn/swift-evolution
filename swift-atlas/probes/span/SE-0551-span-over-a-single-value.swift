// SE-0551: `Span` over a single value
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0551-span-of-one.md
// Implemented in: Swift 6.5
let header = PacketHeader(...)
let c = checksum(Span(ofOne: header).bytes) // borrows `header` in place

var timestamp = UInt64.zero
var span = MutableSpan(ofOne: &timestamp)
parser.read(into: span.mutableBytes)        // writes into `timestamp`
