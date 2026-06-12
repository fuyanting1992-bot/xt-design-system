import SwiftUI

/// Asset Catalog accessors for `XTColors.xcassets`.
/// Drag `XTColors.xcassets` into the Xcode project, then use these names.
public extension Color {
    enum XTAsset {
        public static let brandPrimary = Color("brand-primary")
        public static let brandPrimaryBg = Color("brand-primary-bg")
        public static let info = Color("info")
        public static let infoBg = Color("info-bg")
        public static let warning = Color("warning")
        public static let warningBg = Color("warning-bg")
        public static let error = Color("error")
        public static let errorBg = Color("error-bg")
        public static let success = Color("success")
        public static let successBg = Color("success-bg")
        public static let textPrimary = Color("text-primary")
        public static let textSecondary = Color("text-secondary")
        public static let textTertiary = Color("text-tertiary")
        public static let textDisabled = Color("text-disabled")
        public static let textInverse = Color("text-inverse")
        public static let divider = Color("divider")
        public static let bg = Color("bg")
        public static let bgList = Color("bg-list")
        public static let white = Color("white")
    }
}
