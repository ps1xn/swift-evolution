// SE-0401: Remove Actor Isolation Inference caused by Property Wrappers — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0401-remove-property-wrapper-isolation.md
@propertyWrapper
struct MainValue<T> {
  private var storage: T
  init(wrappedValue: T) { self.storage = wrappedValue }
  @MainActor var wrappedValue: T {
    get { storage }
    set { storage = newValue }
  }
}

struct CounterView {
  @MainValue var count: Int = 0
  func describe() -> String { "CounterView" }
}

func useNonisolated(_ v: CounterView) -> String {
  v.describe()
}
