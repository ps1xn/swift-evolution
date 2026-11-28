// SE-0527: UniqueArray — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0527-rigidarray-uniquearray.md
// Divergencia en Swift 6.4.2: ni el módulo `Containers` ni `RigidArray` existen; `UniqueArray` existe directamente en `Swift` sin `import`.
struct Item: ~Copyable {
  var id: Int
}

func useUniqueArray() -> Int {
  var items = UniqueArray<Item>()
  items.append(Item(id: 1))
  return items.count
}
