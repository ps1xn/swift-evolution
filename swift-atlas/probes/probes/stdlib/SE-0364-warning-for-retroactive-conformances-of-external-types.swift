// SE-0364: Warning for Retroactive Conformances of External Types — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0364-retroactive-conformance-warning.md
import Foundation

extension Date: @retroactive Identifiable {
  public var id: TimeInterval { timeIntervalSince1970 }
}
