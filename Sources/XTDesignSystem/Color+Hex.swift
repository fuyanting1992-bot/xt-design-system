import SwiftUI
import UIKit

// MARK: - Hex Parsing

extension Color {
    /// Creates a color from a hex string such as `#FF7A00` or `FF7A00`.
    init(xtHex hex: String) {
        self.init(uiColor: UIColor(xtHex: hex))
    }
}

extension UIColor {
    /// Creates a color from a hex string such as `#FF7A00` or `FF7A00`.
    convenience init(xtHex hex: String) {
        let sanitized = hex
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "#", with: "")

        var value: UInt64 = 0
        Scanner(string: sanitized).scanHexInt64(&value)

        let red = CGFloat((value & 0xFF0000) >> 16) / 255
        let green = CGFloat((value & 0x00FF00) >> 8) / 255
        let blue = CGFloat(value & 0x0000FF) / 255

        self.init(red: red, green: green, blue: blue, alpha: 1)
    }
}
