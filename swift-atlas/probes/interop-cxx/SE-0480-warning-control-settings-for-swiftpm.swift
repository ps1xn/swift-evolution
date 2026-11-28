// SE-0480: Warning Control Settings for SwiftPM
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0480-swiftpm-warning-control.md
// Implemented in: Swift 6.2
/// The level at which a compiler warning should be treated.
public enum WarningLevel: String {
    /// Treat as a warning.
    ///
    /// Warnings will be displayed during compilation but will not cause the build to fail.
    case warning

    /// Treat as an error.
    ///
    /// Warnings will be elevated to errors, causing the build to fail if any such warnings occur.
    case error
}

extension SwiftSetting { // Same for CSetting and CXXSetting
    public static func treatAllWarnings(
        as level: WarningLevel,
        _ condition: BuildSettingCondition? = nil
    ) -> SwiftSetting // or CSetting or CXXSetting

    public static func treatWarning(
        _ name: String,
        as level: WarningLevel,
        _ condition: BuildSettingCondition? = nil
    ) -> SwiftSetting // or CSetting or CXXSetting
}
