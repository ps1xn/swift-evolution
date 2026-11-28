// SE-0374: Add sleep(for:) to Clock — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0374-clock-sleep-for.md
func pause(on clock: any Clock<Duration>) async throws {
  try await clock.sleep(for: .milliseconds(1))
  try await Task.sleep(for: .milliseconds(1), clock: ContinuousClock())
}
