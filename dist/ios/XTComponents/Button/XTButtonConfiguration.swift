import SwiftUI

// MARK: - Size

public enum XTButtonSize: CaseIterable {
    case large
    case medium
    case small
    case extraSmall

    public var spec: XTButtonTokens.SizeSpec {
        switch self {
        case .large: return XTButtonTokens.large
        case .medium: return XTButtonTokens.medium
        case .small: return XTButtonTokens.small
        case .extraSmall: return XTButtonTokens.extraSmall
        }
    }
}

// MARK: - Variant

/// 按钮类型，对齐 Figma 文档：主按钮 / 次按钮 / 线框 / 文字
public enum XTButtonVariant: CaseIterable {
    case primary
    case secondary
    case outline
    case neutral
    case neutralOutline
    case text
}

// MARK: - Shape

public enum XTButtonShape {
    case pill
    case rounded
}

// MARK: - Width

public enum XTButtonWidth {
    case hug
    case fill(max: CGFloat? = 384)
    case fixed(CGFloat)
}

// MARK: - Icon

public struct XTButtonIcon {
    public enum Position {
        case leading
        case trailing
        case only
    }

    public let image: Image
    public let position: Position

    public init(_ image: Image, position: Position = .leading) {
        self.image = image
        self.position = position
    }

    public static func system(
        _ name: String,
        position: Position = .leading
    ) -> XTButtonIcon {
        XTButtonIcon(Image(systemName: name), position: position)
    }
}
