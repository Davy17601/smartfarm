import SwiftUI

/// Pill under a summary card showing a `PercentBadge`.
/// Expense is always a red down arrow; income and profit are a green up arrow
/// (profit flips to a red down arrow when negative). A displayed 0% is gray with no arrow.
struct PercentBadgeView: View {
    let badge: PercentBadge
    let isExpense: Bool
    /// White-on-color style for badges placed on a colored card (Reports).
    var onDark: Bool = false

    private let green = Color(red: 0.1, green: 0.35, blue: 0.1)
    private let red = Color(red: 0.8, green: 0.1, blue: 0.1)

    var body: some View {
        let isDown = isExpense || badge.value < 0
        let color: Color = onDark
            ? (badge.value == 0 ? Color.white.opacity(0.7) : Color.white)
            : (badge.value == 0 ? Theme.secondaryText : (isDown ? red : green))
        let background: Color = onDark
            ? (isDown && badge.value != 0 ? Color.red.opacity(0.4) : Color.white.opacity(0.25))
            : color.opacity(0.15)
        let arrow: String? = badge.value == 0 ? nil : (isDown ? "arrow.down" : "arrow.up")
        return HStack(spacing: 4) {
            if let arrow = arrow {
                Image(systemName: arrow)
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundColor(color)
            }
            Text(badge.displayText)
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(color)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(background)
        .cornerRadius(8)
    }
}
