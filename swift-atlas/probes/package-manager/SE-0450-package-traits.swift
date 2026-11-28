// SE-0450: Package traits
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0450-swiftpm-package-traits.md
// Implemented in: Swift 6.1
let package = Package(
    name: "Example",
    traits: [
        "Foo",
        .trait(
            name: "Bar",
            enabledTraits: [ // Other traits that are enabled when this trait is being enabled
                "Foo",
            ]
        ),
        .trait(
            name: "FooBar",
            enabledTraits: [
                "Foo",
                "Bar",
            ]
        ),
        .default(enabledTraits: ["Foo"]), // Defines all the default enabled traits
    ],
    /// ...
)
