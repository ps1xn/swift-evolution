// SE-0548: resignRemoteID for remote distributed actor references — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0548-resign-remote-id.md
import Distributed

func releaseRemote<S: DistributedActorSystem>(_ system: S, id: S.ActorID) {
  system.resignRemoteID(id)
}
