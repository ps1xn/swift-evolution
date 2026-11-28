// SE-0472: Starting tasks synchronously from caller context
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0472-task-start-synchronously-on-caller-context.md
// Implemented in: Swift 6.2
@MainActor var thingsHappened: Int = 0

@MainActor func asyncUpdateThingsHappenedCounter() async {
  // for some reason this function MUST be async
  thingsHappened += 1
}

func synchronousFunction() {
  // we know this executes on the MainActor, and can assume so:
  MainActor.assumeIsolated { 
    // The following would error:
    // await asyncUpdateThingsHappenedCounter() 
    // because it is an async call; cannot call from synchronous context
  }
  
  // Using the newly proposed Immediate Task:
  let task = Task.immediate {
    // Now we CAN call the asynchronous function below:
    await asyncUpdateThingsHappenedCounter()
  }
  
  // cannot await on the `task` since still in synchronous context
}
