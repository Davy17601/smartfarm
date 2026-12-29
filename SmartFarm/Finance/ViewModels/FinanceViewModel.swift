import Foundation
import Combine

// Notification name for transaction data changes
extension Notification.Name {
    static let transactionDataDidChange = Notification.Name("transactionDataDidChange")
}

/// Type filter applied to the transaction list.
enum TransactionFilter: String, CaseIterable, Identifiable {
    case all, income, expense
    var id: String { rawValue }
    var displayName: String {
        switch self {
        case .all:     return L("common.all")
        case .income:  return L("finance.income")
        case .expense: return L("finance.expense")
        }
    }
}

/// Drives the Finance tab. Publishes domain structs; delegates persistence to the
/// repository so it can be unit-tested with a mock conforming to
/// `TransactionRepositoryProtocol`.
final class FinanceViewModel: ObservableObject {
    @Published private(set) var transactions: [Transaction] = []
    @Published var filter: TransactionFilter = .all
    @Published var selectedCategory: String?
    @Published var searchText: String = ""

    private let repository: TransactionRepositoryProtocol
    private var cancellables = Set<AnyCancellable>()

    init(repository: TransactionRepositoryProtocol) {
        self.repository = repository
        reload()

        // Listen for transaction changes from other ViewModels
        NotificationCenter.default.publisher(for: .transactionDataDidChange)
            .sink { [weak self] _ in
                self?.reload()
            }
            .store(in: &cancellables)
    }

    func reload() {
        transactions = repository.fetchAll()
    }

    // MARK: - Derived data

    var filteredTransactions: [Transaction] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        return transactions
            .filter { t in
                let matchesType: Bool
                switch filter {
                case .all:     matchesType = true
                case .income:  matchesType = t.type == .income
                case .expense: matchesType = t.type == .expense
                }
                let matchesCategory = selectedCategory == nil || TransactionCategory.stableID(for: t.category) == selectedCategory
                let matchesSearch = query.isEmpty
                    || t.title.localizedCaseInsensitiveContains(query)
                    || t.note.localizedCaseInsensitiveContains(query)
                return matchesType && matchesCategory && matchesSearch
            }
            .sorted { $0.date > $1.date } // newest first
    }

    /// Groups filtered transactions by calendar day, newest day first
    var groupedTransactions: [(date: Date, transactions: [Transaction])] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: filteredTransactions) { transaction in
            calendar.startOfDay(for: transaction.date)
        }
        return grouped
            .map { (date: $0.key, transactions: $0.value.sorted { $0.date > $1.date }) }
            .sorted { $0.date > $1.date }
    }

    // MARK: - Month / all-time totals (converted to the display currency, then summed)

    private func total(_ type: TransactionType, in currency: Currency, month: Date? = nil) -> Double {
        let calendar = Calendar.current
        let matching = transactions.filter { t in
            t.type == type
                && (month.map { calendar.isDate(t.date, equalTo: $0, toGranularity: .month) } ?? true)
        }
        return CurrencyConverter(displayCurrency: currency).total(of: matching)
    }

    /// Income for the current month in the display currency
    func monthIncome(in currency: Currency) -> Double { total(.income, in: currency, month: Date()) }

    /// Expense for the current month in the display currency
    func monthExpense(in currency: Currency) -> Double { total(.expense, in: currency, month: Date()) }

    /// Profit (income - expense) for the current month in the display currency
    func monthProfit(in currency: Currency) -> Double {
        monthIncome(in: currency) - monthExpense(in: currency)
    }

    /// Income for a specific month in the display currency
    func monthIncome(for date: Date, in currency: Currency) -> Double { total(.income, in: currency, month: date) }

    /// Expense for a specific month in the display currency
    func monthExpense(for date: Date, in currency: Currency) -> Double { total(.expense, in: currency, month: date) }

    /// Profit (income - expense) for a specific month in the display currency
    func monthProfit(for date: Date, in currency: Currency) -> Double {
        monthIncome(for: date, in: currency) - monthExpense(for: date, in: currency)
    }

    func totalIncome(in currency: Currency) -> Double { total(.income, in: currency) }
    func totalExpense(in currency: Currency) -> Double { total(.expense, in: currency) }
    func profit(in currency: Currency) -> Double {
        totalIncome(in: currency) - totalExpense(in: currency)
    }

    func transaction(for id: UUID) -> Transaction? {
        transactions.first { $0.id == id }
    }

    // MARK: - Mutations

    func add(_ transaction: Transaction) {
        repository.add(transaction)
        reload()
        // Notify other ViewModels that data changed
        NotificationCenter.default.post(name: .transactionDataDidChange, object: nil)
    }

    func update(_ transaction: Transaction) {
        repository.update(transaction)
        reload()
        // Notify other ViewModels that data changed
        NotificationCenter.default.post(name: .transactionDataDidChange, object: nil)
    }

    func delete(_ transaction: Transaction) {
        repository.delete(id: transaction.id)
        reload()
        // Notify other ViewModels that data changed
        NotificationCenter.default.post(name: .transactionDataDidChange, object: nil)
    }

    /// Delete by offsets within the currently filtered list (List swipe-to-delete).
    func delete(at offsets: IndexSet) {
        let items = filteredTransactions
        offsets.compactMap { items.indices.contains($0) ? items[$0] : nil }
            .forEach { repository.delete(id: $0.id) }
        reload()
        // Notify other ViewModels that data changed
        NotificationCenter.default.post(name: .transactionDataDidChange, object: nil)
    }
}
