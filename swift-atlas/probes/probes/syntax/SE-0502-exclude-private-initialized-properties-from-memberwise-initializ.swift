// SE-0502: Exclude private initialized properties from memberwise initializer — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0502-exclude-private-from-memberwise-init.md
struct Config {
  var host: String
  var port: Int
  private var cached = false
}

struct Caller {
  func build() -> Config {
    Config(host: "localhost", port: 8080)
  }
}
