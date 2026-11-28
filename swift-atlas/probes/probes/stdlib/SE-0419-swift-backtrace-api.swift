// SE-0419: Swift Backtrace API — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0419-backtrace-api.md
import Runtime

func captureFrames() throws -> Int {
  let bt = try Backtrace.capture()
  return bt.frames.count(where: { _ in true })
}
