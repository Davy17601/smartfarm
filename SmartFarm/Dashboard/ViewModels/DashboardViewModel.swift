import Foundation
import Combine

/// Category breakdown for Dashboard pie chart
struct DashboardCategoryBreakdown: Identifiable {
    let id = UUID()
    let category: String
    let amount: Double
    let percentage: Double
}

/// Badge under each Dashboard summary card: the card's amount as a share of the
/// selected month's total income, as a whole number clamped to -100...100.
struct DashboardPercentBadge: Equatable {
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

/// Aggregates data from all repositories for the home Dashboard:
/// current-month profit/loss, latest transactions, and upcoming items.
final class DashboardViewModel: ObservableObject {
    @Published private(set) var transactions: [Transaction] = []
    @Published private(set) var activities: [FarmActivity] = []
    @Published private(set) var reminders: [Reminder] = []

    private let transactionRepository: TransactionRepositoryProtocol
    private let activityRepository: FarmActivityRepositoryProtocol
    private let reminderRepository: ReminderRepositoryProtocol
    private var cancellables = Set<AnyCancellable>()

    init(transactionRepository: TransactionRepositoryProtocol,
         activityRepository: FarmActivityRepositoryProtocol,
         reminderRepository: ReminderRepositoryProtocol) {
        self.transactionRepository = transactionRepository
        self.activityRepository = activityRepository
        self.reminderRepository = reminderRepository
        reload()

        // Listen for transaction changes from other ViewModels (e.g., FinanceViewModel)
        NotificationCenter.default.publisher(for: .transactionDataDidChange)
            .sink { [weak self] _ in
                self?.reloadTransactions()
            }
            .store(in: &cancellables)
    }

    func reload() {
        transactions = transactionRepository.fetchAll()
        activities = activityRepository.fetchAll()
        reminders = reminderRepository.fetchAll()
    }

    func reloadTransactions() {
        transactions = transactionRepository.fetchAll()
    }

    // MARK: - Selected month

    private func monthTransactions(for month: Date, in currency: Currency) -> [Transaction] {
        let calendar = Calendar.current
        return transactions.filter {
            calendar.isDate($0.date, equalTo: month, toGranularity: .month)
                && $0.currency == currency
        }
    }

    func monthIncome(for month: Date, in currency: Currency) -> Double {
        monthTransactions(for: month, in: currency).filter { $0.type == .income }.reduce(0) { $0 + $1.amount }
    }

    func monthExpense(for month: Date, in currency: Currency) -> Double {
        monthTransactions(for: month, in: currency).filter { $0.type == .expense }.reduce(0) { $0 + $1.amount }
    }

    func monthProfit(for month: Date, in currency: Currency) -> Double {
        monthIncome(for: month, in: currency) - monthExpense(for: month, in: currency)
    }

    // MARK: - Share of income (summary card badges)

    func incomeBadge(for month: Date, in currency: Currency) -> DashboardPercentBadge {
        let income = monthIncome(for: month, in: currency)
        return DashboardPercentBadge(amount: income, income: income)
    }

    func expenseBadge(for month: Date, in currency: Currency) -> DashboardPercentBadge {
        DashboardPercentBadge(amount: monthExpense(for: month, in: currency),
                              income: monthIncome(for: month, in: currency))
    }

    func profitBadge(for month: Date, in currency: Currency) -> DashboardPercentBadge {
        DashboardPercentBadge(amount: monthProfit(for: month, in: currency),
                              income: monthIncome(for: month, in: currency))
    }

    // MARK: - Lists

    /// Repository returns newest-first; take the most recent few within the given month.
    func latestTransactions(in month: Date) -> [Transaction] {
        let calendar = Calendar.current
        return Array(transactions.filter {
            calendar.isDate($0.date, equalTo: month, toGranularity: .month)
        }.prefix(5))
    }

    /// All transactions for full history view
    var allTransactions: [Transaction] { transactions }

    func upcomingActivities(within days: Int = 7) -> [FarmActivity] {
        let now = Date()
        let future = Calendar.current.date(byAdding: .day, value: days, to: now) ?? now
        return activities
            .filter { !$0.isCompleted && $0.date >= now && $0.date <= future }
            .sorted { $0.date < $1.date }
    }

    func upcomingReminders(within days: Int = 7) -> [Reminder] {
        let now = Date()
        let future = Calendar.current.date(byAdding: .day, value: days, to: now) ?? now
        return reminders
            .filter { !$0.isCompleted && $0.dueDate >= now && $0.dueDate <= future }
            .sorted { $0.dueDate < $1.dueDate }
    }

    // MARK: - Urgency helpers

    /// Returns localized urgency badge label for a date ("ថ្ងៃនេះ", "ស្អែក", or nil).
    func urgencyBadge(for date: Date) -> String? {
        let calendar = Calendar.current
        if calendar.isDateInToday(date) {
            return L("dashboard.today")
        } else if calendar.isDateInTomorrow(date) {
            return L("dashboard.tomorrow")
        }
        return nil
    }

    // MARK: - Transaction management

    /// Delete a specific transaction
    func deleteTransaction(_ transaction: Transaction) {
        transactionRepository.delete(id: transaction.id)
        reloadTransactions()
        // Notify other ViewModels that data changed
        NotificationCenter.default.post(name: .transactionDataDidChange, object: nil)
    }

    /// Delete the most recently added transaction
    func deleteLastTransaction() {
        guard let lastTransaction = transactions.first else { return }
        deleteTransaction(lastTransaction)
    }

    /// Clear old transactions (older than 30 days)
    func clearOldTransactions() {
        let thirtyDaysAgo = Calendar.current.date(byAdding: .day, value: -30, to: Date()) ?? Date()
        let oldTransactions = transactions.filter { $0.date < thirtyDaysAgo }
        for transaction in oldTransactions {
            transactionRepository.delete(id: transaction.id)
        }
        reloadTransactions()
        // Notify other ViewModels that data changed
        NotificationCenter.default.post(name: .transactionDataDidChange, object: nil)
    }

    // MARK: - Activity management

    /// Update an existing farm activity
    func updateActivity(_ activity: FarmActivity) {
        activityRepository.update(activity)
        reload()
    }

    /// Delete a specific farm activity
    func deleteActivity(_ activity: FarmActivity) {
        activityRepository.delete(id: activity.id)
        reload()
    }

    // MARK: - Category breakdown for pie chart

    /// Computes category breakdown for expenses in the selected currency
    func categoryBreakdown(in currency: Currency) -> [DashboardCategoryBreakdown] {
        let expenses = transactions.filter { $0.type == .expense && $0.currency == currency }
        let total = expenses.reduce(0.0) { $0 + $1.amount }

        guard total > 0 else { return [] }

        // Group by category and sum
        var categoryTotals: [String: Double] = [:]
        for tx in expenses {
            categoryTotals[tx.category, default: 0] += tx.amount
        }

        // Convert to breakdown with percentages, using localized category names
        return categoryTotals.map { category, amount in
            DashboardCategoryBreakdown(
                category: TransactionCategory.localizedName(for: category),
                amount: amount,
                percentage: (amount / total) * 100
            )
        }.sorted { $0.amount > $1.amount } // Sort by amount descending
    }
}
