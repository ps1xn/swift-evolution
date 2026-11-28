// SE-0439: Allow trailing comma in comma-separated lists — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0439-trailing-comma-lists.md
struct Pair<
  A,
  B,
> {
  var value: (A, B,)
}

func makePair(
  _ a: Int,
  _ b: String,
) -> Pair<Int, String,> {
  Pair(value: (a, b,),)
}
