// SE-0548: resignRemoteID for remote distributed actor references
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0548-resign-remote-id.md
// Implemented in: Swift 6.5
public protocol DistributedActorSystem {
  // ... existing requirements, including:
  func resignID(_ id: ActorID)

  /// Invoked when a remote distributed actor reference is deinitializing. 
  /// 
  /// The passed in ID, generally, would have been passed to `resolve(id:as:)` earlier
  /// and a remote distributed reference would have been created as a result of that resolve call.
  ///
  /// - SeeAlso: ``resignID(_:)`` which is invoked for local instances.
  func resignRemoteID(_ id: ActorID)
}

extension DistributedActorSystem {
  public func resignRemoteID(_ id: ActorID) {}
}
