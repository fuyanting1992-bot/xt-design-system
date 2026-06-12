import SwiftUI

/// Xtransfer App 按钮组件
///
/// ```swift
/// XTButton("确认", size: .large, variant: .primary, width: .fill()) { }
/// XTButton("取消", variant: .outline) { }
/// XTButton("刷新", icon: .system("arrow.clockwise", position: .trailing)) { }
/// ```
public struct XTButton: View {
    private let title: String
    private let size: XTButtonSize
    private let variant: XTButtonVariant
    private let shape: XTButtonShape
    private let width: XTButtonWidth
    private let icon: XTButtonIcon?
    private let isLoading: Bool
    private let isEnabled: Bool
    private let action: () -> Void

    public init(
        _ title: String,
        size: XTButtonSize = .medium,
        variant: XTButtonVariant = .primary,
        shape: XTButtonShape = .pill,
        width: XTButtonWidth = .hug,
        icon: XTButtonIcon? = nil,
        isLoading: Bool = false,
        isEnabled: Bool = true,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.size = size
        self.variant = variant
        self.shape = shape
        self.width = width
        self.icon = icon
        self.isLoading = isLoading
        self.isEnabled = isEnabled
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            labelContent
        }
        .buttonStyle(XTButtonStyle(
            size: size,
            variant: variant,
            shape: shape,
            width: width,
            isLoading: isLoading,
            isEnabled: isEnabled
        ))
        .disabled(!isEnabled || isLoading)
    }

    @ViewBuilder
    private var labelContent: some View {
        let spec = size.spec
        let appearance = XTButtonAppearanceResolver.appearance(
            for: variant,
            isEnabled: isEnabled
        )

        HStack(spacing: spec.iconGap) {
            if isLoading {
                ProgressView()
                    .progressViewStyle(.circular)
                    .tint(appearance.foreground)
                    .frame(width: spec.iconSize, height: spec.iconSize)
            } else if let icon, icon.position == .leading || icon.position == .only {
                icon.image
                    .resizable()
                    .scaledToFit()
                    .frame(width: spec.iconSize, height: spec.iconSize)
            }

            if icon?.position != .only {
                Text(title)
                    .font(.system(size: spec.fontSize, weight: spec.fontWeight))
                    .lineLimit(1)
            }

            if !isLoading, let icon, icon.position == .trailing {
                icon.image
                    .resizable()
                    .scaledToFit()
                    .frame(width: spec.iconSize, height: spec.iconSize)
            }
        }
        .foregroundStyle(appearance.foreground)
        .padding(.horizontal, spec.paddingX)
        .frame(maxWidth: expandsToContainer ? .infinity : nil)
    }

    private var expandsToContainer: Bool {
        switch width {
        case .hug: return false
        case .fill, .fixed: return true
        }
    }
}

// MARK: - Presets

public extension XTButton {
    /// 主按钮 — 橙色渐变，常用于页面底部主操作
    static func primary(
        _ title: String,
        size: XTButtonSize = .large,
        width: XTButtonWidth = .fill(),
        action: @escaping () -> Void
    ) -> XTButton {
        XTButton(title, size: size, variant: .primary, width: width, action: action)
    }

    /// 次按钮 — 浅橙底 + 橙色文字
    static func secondary(
        _ title: String,
        size: XTButtonSize = .medium,
        action: @escaping () -> Void
    ) -> XTButton {
        XTButton(title, size: size, variant: .secondary, action: action)
    }

    /// 线框按钮 — 橙色描边
    static func outline(
        _ title: String,
        size: XTButtonSize = .medium,
        action: @escaping () -> Void
    ) -> XTButton {
        XTButton(title, size: size, variant: .outline, action: action)
    }
}
