// SE-0395: Observation — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0395-observability.md
import Observation

@Observable
final class Car {
  var name: String = ""
}

func watch(_ car: Car) -> String {
  withObservationTracking { car.name } onChange: {}
}
