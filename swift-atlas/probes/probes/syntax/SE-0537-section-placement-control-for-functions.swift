// SE-0537: Section Placement Control for Functions — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0537-function-sections.md
// Divergencia en Swift 6.4.2: `@section("...")` en funciones ya compila sin bandera, pero `@section(default)` aún falla con `expected string literal in 'section' attribute`.
@section("__TEXT,__boot")
func firmwareBootEntrypoint() -> Int {
  1
}
