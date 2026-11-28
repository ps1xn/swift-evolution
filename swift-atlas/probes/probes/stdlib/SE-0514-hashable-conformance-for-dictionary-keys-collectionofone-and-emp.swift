// SE-0514: `Hashable` Conformance for `Dictionary.Keys`, `CollectionOfOne` and `EmptyCollection` — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0514-hashable-conformance-for-dictionarykeys-collectionofone-emptycollection.md
func hashAll(_ dict: [String: Int]) -> Int {
  let keysSet: Set<Dictionary<String, Int>.Keys> = [dict.keys]
  let oneSet: Set<CollectionOfOne<Int>> = [CollectionOfOne(1)]
  let emptySet: Set<EmptyCollection<Int>> = [EmptyCollection()]
  return keysSet.count + oneSet.count + emptySet.count
}
