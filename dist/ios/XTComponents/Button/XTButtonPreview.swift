import SwiftUI

#if DEBUG
struct XTButtonPreviewGallery: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                section("主按钮 Primary") {
                    XTButton.primary("大按钮适配", size: .large, width: .fill()) {}
                    XTButton("中按钮适配", size: .medium, variant: .primary) {}
                    XTButton("小按钮适配", size: .small, variant: .primary) {}
                    XTButton("极小按钮", size: .extraSmall, variant: .primary) {}
                }

                section("次按钮 Secondary") {
                    XTButton.secondary("次按钮") {}
                    XTButton("禁用", variant: .secondary, isEnabled: false) {}
                }

                section("线框 Outline") {
                    XTButton.outline("线框按钮") {}
                    XTButton(
                        "带图标",
                        variant: .outline,
                        icon: .system("arrow.clockwise", position: .trailing)
                    ) {}
                }

                section("中性 Neutral") {
                    XTButton("中性按钮", variant: .neutral) {}
                    XTButton("中性线框", variant: .neutralOutline) {}
                    XTButton("文字按钮", variant: .text) {}
                }

                section("图标 & 加载") {
                    XTButton(
                        "刷新",
                        variant: .primary,
                        icon: .system("arrow.clockwise", position: .trailing)
                    ) {}
                    XTButton("加载中", variant: .primary, isLoading: true) {}
                }

                section("固定宽度") {
                    HStack(spacing: 12) {
                        XTButton("140px", width: .fixed(140), variant: .primary) {}
                        XTButton("120px", width: .fixed(120), variant: .outline) {}
                    }
                }

                section("圆角矩形") {
                    XTButton(
                        "圆角矩形",
                        variant: .primary,
                        shape: .rounded,
                        width: .fill()
                    ) {}
                }
            }
            .padding(24)
        }
        .background(XTColor.Surface.bg)
    }

    private func section(_ title: String, @ViewBuilder content: () -> some View) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .foregroundStyle(XTColor.Text.primary)
            VStack(alignment: .leading, spacing: 8, content: content)
        }
    }
}

#Preview("XTButton Gallery") {
    XTButtonPreviewGallery()
}
#endif
