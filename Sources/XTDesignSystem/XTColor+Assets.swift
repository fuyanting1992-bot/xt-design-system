import SwiftUI

/// Asset Catalog accessors for bundled `XTColors.xcassets`.
public extension Color {
    enum XTAsset {
        private static let bundle = Bundle.module

        public static let brandPrimary = Color("brand-primary", bundle: bundle)
        public static let brandPrimaryBg = Color("brand-primary-bg", bundle: bundle)
        public static let info = Color("info", bundle: bundle)
        public static let infoBg = Color("info-bg", bundle: bundle)
        public static let warning = Color("warning", bundle: bundle)
        public static let warningBg = Color("warning-bg", bundle: bundle)
        public static let error = Color("error", bundle: bundle)
        public static let errorBg = Color("error-bg", bundle: bundle)
        public static let success = Color("success", bundle: bundle)
        public static let successBg = Color("success-bg", bundle: bundle)
        public static let textPrimary = Color("text-primary", bundle: bundle)
        public static let textSecondary = Color("text-secondary", bundle: bundle)
        public static let textTertiary = Color("text-tertiary", bundle: bundle)
        public static let textDisabled = Color("text-disabled", bundle: bundle)
        public static let textInverse = Color("text-inverse", bundle: bundle)
        public static let divider = Color("divider", bundle: bundle)
        public static let bg = Color("bg", bundle: bundle)
        public static let bgList = Color("bg-list", bundle: bundle)
        public static let white = Color("white", bundle: bundle)
    }
}
