// SE-0441: Formalize ‘language mode’ terminology
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0441-formalize-language-mode-terminology.md
// Implemented in: Swift 6.1
@available(_PackageDescription, introduced: 6)
Package(
	name: String,
	defaultLocalization: [LanguageTag]? = nil.
	platforms: [SupportedPlatform]? = nil,
	products: [Product] = [],
	dependencies: [Package.Dependency] = [],
	targets: [Target] = [],
	swiftLanguageModes: [SwiftLanguageMode]? = nil,
	cLanguageStandard: CLanguageStandard? = nil,
	cxxLanguageStandard: CXXLanguageStandard? = nil
)
