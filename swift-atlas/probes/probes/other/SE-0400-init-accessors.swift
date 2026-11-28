// SE-0400: Init Accessors — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0400-init-accessors.md
struct Angle {
  var degrees: Double
  var radians: Double {
    @storageRestrictions(initializes: degrees)
    init(initialValue) { degrees = initialValue * 180 / .pi }
    get { degrees * .pi / 180 }
    set { degrees = newValue * 180 / .pi }
  }
  init(radians: Double) { self.radians = radians }
}

let a = Angle(radians: .pi)
