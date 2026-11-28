// SE-0475: Transactional Observation of Values — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0475-observed.md
import Observation

func streamValues() async {
  let values = Observations { 42 }
  for await v in values {
    _ = v
    break
  }
}
