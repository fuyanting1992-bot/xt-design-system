import SwiftUI

struct XTButtonStyle: ButtonStyle {
    let size: XTButtonSize
    let variant: XTButtonVariant
    let shape: XTButtonShape
    let width: XTButtonWidth
    let isLoading: Bool
    let isEnabled: Bool

    func makeBody(configuration: Configuration) -> some View {
        let appearance = XTButtonAppearanceResolver.appearance(
            for: variant,
            isEnabled: isEnabled
        )
        let spec = size.spec
        let isPressed = configuration.isPressed && isEnabled && !isLoading

        configuration.label
            .frame(maxWidth: resolvedMaxWidth(spec: spec))
            .frame(height: spec.height)
            .background(backgroundView(appearance: appearance, isPressed: isPressed, spec: spec))
            .overlay(borderOverlay(appearance: appearance, spec: spec))
            .clipShape(clipShape(spec: spec))
            .opacity(isEnabled ? 1 : 1)
            .animation(.easeOut(duration: 0.15), value: isPressed)
    }

    @ViewBuilder
    private func backgroundView(
        appearance: XTButtonAppearance,
        isPressed: Bool,
        spec: XTButtonTokens.SizeSpec
    ) -> some View {
        if appearance.usesGradient && !isPressed {
            XTGradient.brandPrimary
        } else {
            Rectangle().fill(
                isPressed
                    ? (appearance.pressedBackground ?? appearance.background)
                    : appearance.background
            )
        }
    }

    @ViewBuilder
    private func borderOverlay(
        appearance: XTButtonAppearance,
        spec: XTButtonTokens.SizeSpec
    ) -> some View {
        if let border = appearance.border {
            RoundedRectangle(cornerRadius: cornerRadius(spec: spec))
                .strokeBorder(border, lineWidth: XTButtonTokens.borderWidth)
        }
    }

    private func clipShape(spec: XTButtonTokens.SizeSpec) -> some Shape {
        let radius = cornerRadius(spec: spec)
        return RoundedRectangle(cornerRadius: radius, style: .continuous)
    }

    private func cornerRadius(spec: XTButtonTokens.SizeSpec) -> CGFloat {
        switch shape {
        case .pill: return spec.cornerRadiusPill
        case .rounded: return XTButtonTokens.roundedCornerRadius(for: size)
        }
    }

    private func resolvedMaxWidth(spec: XTButtonTokens.SizeSpec) -> CGFloat? {
        switch width {
        case .hug:
            return nil
        case .fill(let max):
            return max ?? spec.maxWidth
        case .fixed(let value):
            return value
        }
    }
}
