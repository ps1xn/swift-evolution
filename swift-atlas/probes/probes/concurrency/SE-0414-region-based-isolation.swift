// SE-0414: Region based Isolation — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0414-region-based-isolation.md
class Client {
  var name: String
  init(name: String) { self.name = name }
}

actor ClientStore {
  var clients: [Client] = []
  func add(_ c: Client) { clients.append(c) }
}

func register(in store: ClientStore) async {
  let c = Client(name: "Ada")
  await store.add(c)
}
