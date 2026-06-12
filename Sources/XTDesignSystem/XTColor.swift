import SwiftUI
import UIKit

/// Xtransfer App color tokens.
/// Source: Figma「Color 颜色」— fileKey `Ae9GhgyjlmHzTxxZr3WlTB`, node `1:94`
public enum XTColor {

    // MARK: - Brand 品牌色

    public enum Brand {
        /// 一级头部、按钮、icon、文字链
        public static let primary = Color(xtHex: "#FF7A00")
        /// 品牌浅色背景（主色 +90% 白）
        public static let primaryBg = Color(xtHex: "#FFF2E5")

        public enum Scale {
            public static let c100 = Color(xtHex: "#FF7A00")
            public static let c90 = Color(xtHex: "#FF871A")
            public static let c80 = Color(xtHex: "#FF9533")
            public static let c70 = Color(xtHex: "#FFA24D")
            public static let c60 = Color(xtHex: "#FFAF66")
            public static let c50 = Color(xtHex: "#FFBD80")
            public static let c40 = Color(xtHex: "#FFCA99")
            public static let c30 = Color(xtHex: "#FFD7B3")
            public static let c20 = Color(xtHex: "#FFE5CC")
            public static let c10 = Color(xtHex: "#FFF2E5")
        }
    }

    // MARK: - Functional 辅助色

    public enum Functional {
        /// 时间等待、信息提示
        public static let info = Color(xtHex: "#0092FF")
        public static let infoBg = Color(xtHex: "#E5F4FF")

        /// 警告提示
        public static let warning = Color(xtHex: "#FFA800")
        public static let warningBg = Color(xtHex: "#FFF6E5")

        /// 错误提示
        public static let error = Color(xtHex: "#FF4D4D")
        public static let errorBg = Color(xtHex: "#FFEDED")

        /// 成功提示
        public static let success = Color(xtHex: "#00CC6F")
        public static let successBg = Color(xtHex: "#E5FAF1")
    }

    // MARK: - Text 文字色

    public enum Text {
        /// 标题、主要内容
        public static let primary = Color(xtHex: "#222222")
        /// 段落、内容文案
        public static let secondary = Color(xtHex: "#666666")
        /// 辅助性文案
        public static let tertiary = Color(xtHex: "#999999")
        /// 不可点击、暗提示
        public static let disabled = Color(xtHex: "#CCCCCC")
        /// 深色背景上的反白文字
        public static let inverse = Color(xtHex: "#FFFFFF")
    }

    // MARK: - Surface 背景 / 分割

    public enum Surface {
        /// 分割线
        public static let divider = Color(xtHex: "#E2E2E2")
        /// 全局背景
        public static let bg = Color(xtHex: "#F5F5F5")
        /// 列表背景、推荐语
        public static let bgList = Color(xtHex: "#F9F9F9")
        /// 白色背景 / 卡片
        public static let white = Color(xtHex: "#FFFFFF")
    }
}

// MARK: - UIKit Bridge

public extension XTColor {
    enum UI {
        public enum Brand {
            public static let primary = UIColor(xtHex: "#FF7A00")
            public static let primaryBg = UIColor(xtHex: "#FFF2E5")
        }

        public enum Functional {
            public static let info = UIColor(xtHex: "#0092FF")
            public static let infoBg = UIColor(xtHex: "#E5F4FF")
            public static let warning = UIColor(xtHex: "#FFA800")
            public static let warningBg = UIColor(xtHex: "#FFF6E5")
            public static let error = UIColor(xtHex: "#FF4D4D")
            public static let errorBg = UIColor(xtHex: "#FFEDED")
            public static let success = UIColor(xtHex: "#00CC6F")
            public static let successBg = UIColor(xtHex: "#E5FAF1")
        }

        public enum Text {
            public static let primary = UIColor(xtHex: "#222222")
            public static let secondary = UIColor(xtHex: "#666666")
            public static let tertiary = UIColor(xtHex: "#999999")
            public static let disabled = UIColor(xtHex: "#CCCCCC")
            public static let inverse = UIColor(xtHex: "#FFFFFF")
        }

        public enum Surface {
            public static let divider = UIColor(xtHex: "#E2E2E2")
            public static let bg = UIColor(xtHex: "#F5F5F5")
            public static let bgList = UIColor(xtHex: "#F9F9F9")
            public static let white = UIColor(xtHex: "#FFFFFF")
        }
    }
}
