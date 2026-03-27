import SwiftUI

enum Theme {

    // MARK: - Colors

    /// Navy #0a2540
    static let navy = Color(red: 0.04, green: 0.15, blue: 0.25)
    /// Green #1a7a5c
    static let green = Color(red: 0.10, green: 0.48, blue: 0.36)
    /// Gold #c4a35a
    static let gold = Color(red: 0.77, green: 0.64, blue: 0.35)

    static let textPrimary = Color.primary
    static let textSecondary = Color.secondary
    static let cardBackground = Color(.systemBackground).opacity(0.8)
    static let divider = Color(.separator)

    // MARK: - Typography

    static let largeTitleFont: Font = .system(size: 34, weight: .bold, design: .default)
    static let titleFont: Font = .system(size: 22, weight: .semibold, design: .default)
    static let headlineFont: Font = .system(size: 17, weight: .semibold, design: .default)
    static let bodyFont: Font = .system(size: 17, weight: .regular, design: .default)
    static let captionFont: Font = .system(size: 13, weight: .regular, design: .default)

    // MARK: - Spacing

    static let spacingSmall: CGFloat = 8
    static let spacingMedium: CGFloat = 16
    static let spacingLarge: CGFloat = 24
    static let spacingXLarge: CGFloat = 32

    enum spacing {
        static let small: CGFloat = 8
        static let medium: CGFloat = 16
        static let large: CGFloat = 24
        static let xlarge: CGFloat = 32
    }

    // MARK: - Corner Radius

    static let cornerRadiusSmall: CGFloat = 8
    static let cornerRadiusMedium: CGFloat = 12
    static let cornerRadiusLarge: CGFloat = 16
    static let cornerRadiusXLarge: CGFloat = 24

    enum cornerRadius {
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let xlarge: CGFloat = 24
    }

    // MARK: - Shadow

    static let cardShadowColor = Color.black.opacity(0.08)
    static let cardShadowRadius: CGFloat = 8
    static let cardShadowX: CGFloat = 0
    static let cardShadowY: CGFloat = 2
}

// MARK: - Card Shadow ViewModifier

struct CardShadowModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .shadow(
                color: Theme.cardShadowColor,
                radius: Theme.cardShadowRadius,
                x: Theme.cardShadowX,
                y: Theme.cardShadowY
            )
    }
}

extension View {
    func cardShadow() -> some View {
        modifier(CardShadowModifier())
    }
}
