// SE-0458: Opt-in Strict Memory Safety Checking — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0458-strict-memory-safety.md
#if !hasFeature(StrictMemorySafety)
#error("Requires -strict-memory-safety")
#endif

@unsafe
func readRaw(_ p: UnsafePointer<Int>) -> Int {
  unsafe p.pointee
}

@safe
func safeWrapper(_ value: Int) -> Int {
  withUnsafePointer(to: value) { ptr in
    unsafe readRaw(ptr)
  }
}
