// SE-0442: Allow TaskGroup's ChildTaskResult Type To Be Inferred
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0442-allow-taskgroup-childtaskresult-type-to-be-inferred.md
// Implemented in: Swift 6.1
let messages = await withTaskGroup(of: Message.self) { group in
  for id in ids {
    group.addTask { await downloadMessage(for: id) }
  }

  var messages: [Message] = []
  for await message in group {
    messages.append(message)
  }
  return messages
}
