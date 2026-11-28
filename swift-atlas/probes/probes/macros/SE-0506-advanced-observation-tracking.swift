// SE-0506: Advanced Observation Tracking — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0506-advanced-observation-tracking.md
// Divergencia en Swift 6.4.2: la propuesta nombra la función continua `withContinuousObservationTracking`, pero en el módulo Observation se llama `withContinuousObservation`.
import Observation

func trackChanges() -> ObservationTracking.Token {
  let value: Int = withObservationTracking(options: [.willSet, .didSet]) {
    42
  } onChange: { _ in }
  _ = value
  return withContinuousObservation(options: .didSet) { _ in }
}
