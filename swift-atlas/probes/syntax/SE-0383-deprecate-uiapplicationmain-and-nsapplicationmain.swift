// SE-0383: Deprecate @UIApplicationMain and @NSApplicationMain
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0383-deprecate-uiapplicationmain-and-nsapplicationmain.md
// Implemented in: Swift 5.10
@UIApplicationMain // warning: '@UIApplicationMain' is deprecated in Swift 5 
                   // fixit: Change `@UIApplicationMain` to `@main` 
final class MyApplication: UIResponder, UIApplicationDelegate {
  /**/
}
