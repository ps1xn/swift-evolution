// SE-0489: Improve `EncodingError` and `DecodingError`'s printed descriptions
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0489-codable-error-printing.md
// Implemented in: Swift 6.3
struct Person: Codable {
  var name: String
  var home: Home
}

struct Home: Codable {
  var city: String
  var country: Country
}

struct Country: Codable {
  var name: String
  var population: Int
}
