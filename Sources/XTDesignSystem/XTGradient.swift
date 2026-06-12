import SwiftUI

/// Xtransfer App gradient tokens.
public enum XTGradient {
    /// 品牌主色渐变 — 一级头部、按钮
    public static let brandPrimary = LinearGradient(
        colors: [
            Color(xtHex: "#FF9533"),
            Color(xtHex: "#FF7A00"),
        ],
        startPoint: .leading,
        endPoint: .trailing
    )

    /// 蓝色渐变
    public static let info = LinearGradient(
        colors: [
            Color(xtHex: "#33B3FF"),
            Color(xtHex: "#0092FF"),
        ],
        startPoint: .leading,
        endPoint: .trailing
    )

    /// 红色渐变
    public static let error = LinearGradient(
        colors: [
            Color(xtHex: "#FF8080"),
            Color(xtHex: "#FF4D4D"),
        ],
        startPoint: .leading,
        endPoint: .trailing
    )
}
