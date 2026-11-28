// SE-0390: Noncopyable structs and enums — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0390-noncopyable-structs-and-enums.md
struct Handle: ~Copyable {
  var fd: Int32
  deinit {}
}

enum Resource: ~Copyable {
  case open(Handle)
  case closed
}

func makeResource() -> Resource {
  .open(Handle(fd: 3))
}
