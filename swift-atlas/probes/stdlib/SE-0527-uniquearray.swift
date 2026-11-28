// SE-0527: UniqueArray
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0527-rigidarray-uniquearray.md
// Implemented in: Swift 6.4
import Containers

struct FileHandle: ~Copyable {
  let fd: UInt32

  init(reading path: String) throws { fd = try open(path, .read) }

  deinit {
    try! close(fd)
  }
}

let foo = try FileHandle(reading: "foo.txt")
let bar = try FileHandle(reading: "bar.md")

var a = UniqueArray<FileHandle>()
a.append(foo) // OK, consumes `foo`
a.append(bar) // OK, consumes `bar`

var b = a // OK, consumes `a`, moving the array instance into `b`

b.append(try FileHandle(reading: "baz.swift")) // OK
// `b` now contains open handles for foo.txt, bar.md, and baz.swift

a.append(try FileHandle(reading: "Info.plist")) // error: `a` used after consume (used here)
