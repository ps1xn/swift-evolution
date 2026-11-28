// SE-0429: Partial consumption of noncopyable values — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0429-partial-consumption.md
struct Unique: ~Copyable {
  var v: Int
}

struct Pair: ~Copyable {
  let first: Unique
  let second: Unique
}

func take(_ u: consuming Unique) -> Int { u.v }

func split(_ p: consuming Pair) -> Int {
  take(p.first) + take(p.second)
}
