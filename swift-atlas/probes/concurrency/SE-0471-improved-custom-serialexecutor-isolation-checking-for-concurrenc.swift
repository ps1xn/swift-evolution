// SE-0471: Improved Custom SerialExecutor isolation checking for Concurrency Runtime
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0471-SerialExecutor-isIsolated.md
// Implemented in: Swift 6.2
@MainActor 
var counter: Int = num

protocol P {
  // Always called by the main actor, 
  // yet protocol author forgot to annotate the method or protocol using @MainActor
  func actuallyWeKnowForSureThisIsCalledFromTheMainActor()
}

struct Impl: P {
  func actuallyWeKnowForSureThisIsCalledFromTheMainActor() {
    MainActor.assumeIsolated { // we know this is safe here
      counter += 1
    }
  }
}

@MainActor
func call(p: some P) {
  p.actuallyWeKnowForSureThisIsCalledFromTheMainActor()
}
