// SE-0492: Section Placement Control
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0492-section-control.md
// Implemented in: Swift 6.3
// MyXCTestModule
@objc class TableValidationTests: XCTestCase {
    func test1() { ... }
}

// Testing framework, pseudo-code
let classList = objc_copyClassList(...)
for aClass in classList {
  if aClass is XCTestCase {
    let methodList = class_copyMethodList(aClass)
    ...
  }
}
