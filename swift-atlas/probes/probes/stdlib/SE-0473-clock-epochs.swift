// SE-0473: Clock Epochs — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0473-clock-epochs.md
func measureEpochs() -> (Duration, Duration) {
  let continuous = ContinuousClock()
  let suspending = SuspendingClock()
  return (continuous.now - continuous.systemEpoch, suspending.now - suspending.systemEpoch)
}
