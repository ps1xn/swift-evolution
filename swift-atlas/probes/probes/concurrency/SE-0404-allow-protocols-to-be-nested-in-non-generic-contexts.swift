// SE-0404: Allow Protocols to be Nested in Non-Generic Contexts — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0404-nested-protocols.md
class TableView {
  protocol Delegate: AnyObject {
    func didSelect(row: Int)
  }
}

final class Handler: TableView.Delegate {
  func didSelect(row: Int) {}
}
