import SwiftUI

/// Color palette for the Home tab's redesign — kept separate from `Theme`
/// (used by Finance/Reports/Settings/Calendar) and from `CalendarTheme`, so
/// Home can use its own richer colors without changing any other screen's
/// palette. The floating bottom tab bar (`MainTabView`/`CustomTabBar`) also
/// draws from here since it's the Home tab's always-visible chrome, not a
/// separate screen.
///
/// Rebalanced twice: first toward a medium level (richer than the original
/// pale pastels, lighter than an earlier all-dark-fill pass), then lightened
/// ~15-20% further for readability while keeping the same hues. Large fills
/// (tiles, the today card) use light/medium-light tones; text and small
/// accents (titles, pills, icons) stay dark for contrast.
enum HomeTheme {
    // MARK: Page background

    static let pageBackground = Color(hex: 0xF3F8F1)

    // MARK: Header & body text

    /// Deep forest green for headline text only — greeting title, section
    /// titles, the quick-add "+" circle, the view-all link — kept dark for
    /// contrast on light backgrounds (not used as a large fill; see
    /// `mediumGreen` for that).
    static let deepGreen = Color(hex: 0x1B5E20)
    /// Medium-dark green for solid accent fills that need to stay legible
    /// but not near-black — schedule pill badges, the selected tab pill.
    static let mediumGreen = Color(hex: 0x2E7D32)
    /// Muted dark green-gray for secondary/subtitle copy (~7:1 on white).
    static let subtitleGreen = Color(hex: 0x33503A)
    /// Near-opaque white behind the floating greeting header row.
    static let headerCard = Color.white.opacity(0.97)

    // MARK: Today card — medium-deep, fully opaque green gradient (the
    // previous lighter pass read as washed out / low-contrast with the
    // white text on top)

    static let todayCardStart = Color(hex: 0x2E7D32)
    static let todayCardEnd   = Color(hex: 0x4CAF50)

    // MARK: Grid tiles (quick-action shortcuts)

    /// Lighter, fully opaque tile fills (~15-20% lighter than the previous
    /// medium pass, same hues) so the dark label text and the deeper icon
    /// shade both read clearly on top.
    static let tileAddCropBackground       = Color(hex: 0xA5D6A7)  // green
    static let tileAddCropIcon             = Color(hex: 0x2E7D32)  // deeper green
    static let tileNotificationsBackground = Color(hex: 0xFFCC80)  // orange/amber
    static let tileNotificationsIcon       = Color(hex: 0xEF6C00)  // deeper orange
    static let tileReportsBackground       = Color(hex: 0x80CBC4)  // teal
    static let tileReportsIcon             = Color(hex: 0x00796B)  // deeper teal
    static let tileSettingsBackground      = Color(hex: 0xB0BEC5)  // blue-gray
    static let tileSettingsIcon            = Color(hex: 0x455A64)  // deeper blue-gray
    /// Very dark green-black label text — strong contrast against all 4
    /// medium-light tile fills above.
    static let tileLabelText = Color(hex: 0x1B2A1F)

    // MARK: Category chips (quick-add shortcuts)

    /// Solid, saturated icon colors for the category chips — distinct from
    /// `FarmActivityCategory.color` (`Theme.Category`, shared with
    /// Calendar/Reports) so Home can use its own tones. Chip backgrounds
    /// stay the shared pale `Theme.Category.*Tint` colors (already light).
    static let chipWatering    = Color(hex: 0x1565C0)
    static let chipFertilizing = Color(hex: 0xEF6C00)
    static let chipHarvest     = Color(hex: 0xFF8F00)
    static let chipCare        = Color(hex: 0x6A1B9A)
    /// Very dark green-black label text, reused for both chip and grid-tile
    /// captions on light backgrounds.
    static let darkLabelText = tileLabelText

    /// Home-only saturated accent per activity category — used by the
    /// category chips and the upcoming-schedule icon badges. Distinct from
    /// `FarmActivityCategory.color` (`Theme.Category`, shared with
    /// Calendar/Reports) so Home can use its own tones independently.
    static func categoryAccent(_ category: FarmActivityCategory) -> Color {
        switch category {
        case .watering:    return chipWatering
        case .fertilizing: return chipFertilizing
        case .harvest:     return chipHarvest
        case .care:        return chipCare
        case .planting:    return tileAddCropIcon
        }
    }

    /// Home-only accent for reminder rows — distinct from `Theme.brand`
    /// (shared app-wide) so Home's schedule list stays independent.
    static let reminderAccent = deepGreen

    // MARK: Upcoming-schedule section

    static let scheduleCardBorder = deepGreen.opacity(0.10)
    /// Fill for the "ថ្ងៃនេះ" / days-left pill badges — a clear, legible
    /// green (not near-black) behind white text.
    static let pillGreen = mediumGreen

    // MARK: Bottom tab bar

    /// Deeper green pill behind the selected tab — distinct from
    /// `mediumGreen` (used elsewhere for pill badges) so this bar can move
    /// independently — with white bold label/icon on top.
    static let tabSelected = Color(hex: 0x388E3C)
    /// Darker, semibold-weight gray-green for unselected tab icons/labels.
    static let tabUnselected = Color(hex: 0x3A453E)
}

private extension Color {
    init(hex: UInt32) {
        self.init(red: Double((hex >> 16) & 0xFF) / 255,
                   green: Double((hex >> 8) & 0xFF) / 255,
                   blue: Double(hex & 0xFF) / 255)
    }
}
