import SwiftUI

/// Button layout & style tokens from Figma「Button 按钮」node 1:95
public enum XTButtonTokens {

    // MARK: - Size

    public struct SizeSpec {
        public let height: CGFloat
        public let fontSize: CGFloat
        public let fontWeight: Font.Weight
        public let paddingX: CGFloat
        public let iconSize: CGFloat
        public let iconGap: CGFloat
        public let maxWidth: CGFloat?

        public var cornerRadiusPill: CGFloat { height / 2 }
    }

    public static let large = SizeSpec(
        height: 48, fontSize: 16, fontWeight: .semibold,
        paddingX: 24, iconSize: 18, iconGap: 6, maxWidth: 384
    )
    public static let medium = SizeSpec(
        height: 40, fontSize: 15, fontWeight: .semibold,
        paddingX: 20, iconSize: 16, iconGap: 4, maxWidth: nil
    )
    public static let small = SizeSpec(
        height: 32, fontSize: 14, fontWeight: .medium,
        paddingX: 16, iconSize: 14, iconGap: 4, maxWidth: nil
    )
    public static let extraSmall = SizeSpec(
        height: 28, fontSize: 12, fontWeight: .medium,
        paddingX: 12, iconSize: 12, iconGap: 2, maxWidth: nil
    )

    // MARK: - Shape

    public static let borderWidth: CGFloat = 1

    public static func roundedCornerRadius(for size: XTButtonSize) -> CGFloat {
        switch size {
        case .large, .medium: return 8
        case .small, .extraSmall: return 6
        }
    }

    // MARK: - Fixed widths

    public static let width120: CGFloat = 120
    public static let width140: CGFloat = 140
}

// MARK: - Variant colors

public struct XTButtonAppearance {
    public let background: Color
    public let foreground: Color
    public let border: Color?
    public let pressedBackground: Color?
    public let usesGradient: Bool

    public init(
        background: Color,
        foreground: Color,
        border: Color? = nil,
        pressedBackground: Color? = nil,
        usesGradient: Bool = false
    ) {
        self.background = background
        self.foreground = foreground
        self.border = border
        self.pressedBackground = pressedBackground
        self.usesGradient = usesGradient
    }
}

public enum XTButtonAppearanceResolver {
    public static func appearance(
        for variant: XTButtonVariant,
        isEnabled: Bool
    ) -> XTButtonAppearance {
        guard isEnabled else {
            return XTButtonAppearance(
                background: XTColor.Surface.bg,
                foreground: XTColor.Text.disabled
            )
        }

        switch variant {
        case .primary:
            return XTButtonAppearance(
                background: XTColor.Brand.primary,
                foreground: XTColor.Text.inverse,
                pressedBackground: Color(xtHex: "#FF871A"),
                usesGradient: true
            )
        case .secondary:
            return XTButtonAppearance(
                background: XTColor.Brand.primaryBg,
                foreground: XTColor.Brand.primary,
                pressedBackground: XTColor.Brand.Scale.c20
            )
        case .outline:
            return XTButtonAppearance(
                background: .clear,
                foreground: XTColor.Brand.primary,
                border: XTColor.Brand.primary,
                pressedBackground: XTColor.Brand.primaryBg
            )
        case .neutral:
            return XTButtonAppearance(
                background: XTColor.Surface.white,
                foreground: XTColor.Text.primary,
                pressedBackground: XTColor.Surface.bgList
            )
        case .neutralOutline:
            return XTButtonAppearance(
                background: .clear,
                foreground: XTColor.Text.secondary,
                border: XTColor.Surface.divider,
                pressedBackground: XTColor.Surface.bg
            )
        case .text:
            return XTButtonAppearance(
                background: .clear,
                foreground: XTColor.Brand.primary,
                pressedBackground: XTColor.Brand.primaryBg
            )
        }
    }
}
