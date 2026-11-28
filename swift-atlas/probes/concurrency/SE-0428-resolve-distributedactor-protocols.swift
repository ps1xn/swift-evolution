// SE-0428: Resolve DistributedActor protocols
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0428-resolve-distributed-actor-protocols.md
// Implemented in: Swift 6.0
import Distributed
import DistributedCluster // github.com/apple/swift-distributed-actors

protocol Greeter: DistributedActor {
  distributed func greet(name: String) -> String
}

distributed actor EnglishGreeter: Greeter {
  typealias ActorSystem = ClusterSystem
  
  func greet(name: String) -> String {
    "Hello, \(name)!"
  }
}

let system: ClusterSystem = ...

let knownID: EnglishGreeter.ID = /* obtained ID using discovery mechanisms, see ClusterSystem */
let remote: EnglishGreeter = try EnglishGreeter.resolve(id: knownID, using: system)

// remote call (implicitly async and throwing, due to e.g. network errors)
let greeting = try await remote.greet(name: "Caplin")
assert(greeting == "Hello, Caplin!")
