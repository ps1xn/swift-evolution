// SE-0472: Starting tasks synchronously from caller context — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0472-task-start-synchronously-on-caller-context.md
func startImmediate() async {
  let t1 = Task.immediate { 1 }
  let t2 = Task.immediateDetached { 2 }
  await withTaskGroup { group in
    group.addImmediateTask { 3 }
  }
  _ = await (t1.value, t2.value)
}
