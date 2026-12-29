import Foundation

/// Badge shown under a summary card: the card's amount as a share of the selected
/// month's total income, as a whole number clamped to -100...100.
struct PercentBadge: Equatable {
    /// Signed whole percentage in -100...100 (never NaN/inf).
    let value: Int

    /// amount / income * 100, rounded and clamped. Income (or amount) below
    /// half a cent / riel counts as zero, so there is never a division by zero.
    init(amount: Double, income: Double) {
        let epsilon = 0.005
        guard income >= epsilon, abs(amount) >= epsilon else { value = 0; return }
        let raw = amount / income * 100
        guard raw.isFinite else { value = 0; return }
        value = Int(min(100, max(-100, raw.rounded())))
    }

    /// e.g. "57%", "−43%"; Khmer digits when the app language is Khmer.
    var displayText: String {
        LocalizedDate.localizedDigits("\(value < 0 ? "−" : "")\(abs(value))%")
    }
}

/// The three badges of the Income / Expense / Profit summary cards, computed from one
/// month's totals. Shared by the Dashboard and the Finance tab so the rule lives in one place.
struct SummaryPercentBadges: Equatable {
    let income: PercentBadge
    let expense: PercentBadge
    let profit: PercentBadge

    init(income: Double, expense: Double) {
        self.income = PercentBadge(amount: income, income: income)
        self.expense = PercentBadge(amount: expense, income: income)
        self.profit = PercentBadge(amount: income - expense, income: income)
    }
}
