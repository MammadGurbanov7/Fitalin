import SwiftUI

enum AppTheme {
    static let background        = Color(hex: "#0D0D0D")
    static let card              = Color(hex: "#1A1A1A")
    static let cardSoft          = Color(hex: "#1F1F1F")
    static let accent            = Color(hex: "#C8FF00")
    static let textPrimary       = Color.white
    static let textSecondary     = Color(hex: "#888888")
    static let textMuted         = Color(hex: "#444444")
    static let stroke            = Color(hex: "#2A2A2A")

    static let cardRadius: CGFloat   = 14
    static let inputRadius: CGFloat  = 12
    static let btnRadius: CGFloat    = 14
    static let pad: CGFloat          = 16
}

extension Color {
    init(hex: String) {
        let h = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var val: UInt64 = 0
        Scanner(string: h).scanHexInt64(&val)
        let a: UInt64 = 255
        let r = val >> 16 & 0xFF
        let g = val >> 8  & 0xFF
        let b = val       & 0xFF
        self.init(.sRGB,
                  red:   Double(r)/255,
                  green: Double(g)/255,
                  blue:  Double(b)/255,
                  opacity: Double(a)/255)
    }
}
