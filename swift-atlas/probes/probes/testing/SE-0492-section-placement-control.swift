// SE-0492: Section Placement Control — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0492-section-control.md
@section("__DATA,__mysection")
@used
let sectionEntry: Int = 42

@section("__DATA,__mysection")
nonisolated(unsafe) var mutableSectionEntry: Int = 7
