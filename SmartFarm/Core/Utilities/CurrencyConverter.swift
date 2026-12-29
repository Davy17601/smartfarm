import Foundation

/// Display-only currency conversion. Stored transaction amounts and currencies are
/// never modified; this only decides how a stored amount is shown and summed.
///
/// `rate` is Riel per 1 US dollar and comes from `AppSettings.exchangeRate`
/// (the single source of truth).
struct CurrencyConverter {
    let displayCurrency: Currency
    let rate: Double

    init(displayCurrency: Currency, rate: Double = AppSettings.shared.exchangeRate) {
        self.displayCurrency = displayCurrency
        self.rate = rate > 0 && rate.isFinite ? rate : AppSettings.defaultExchangeRate
    }

    /// Converts `amount` from `currency` to the display currency.
    func convert(_ amount: Double, from currency: Currency) -> Double {
        guard currency != displayCurrency else { return amount }
        switch (currency, displayCurrency) {
        case (.khr, .usd): return amount / rate
        case (.usd, .khr): return amount * rate
        default:           return amount
        }
    }

    /// A transaction's amount in the display currency.
    func amount(of transaction: Transaction) -> Double {
        convert(transaction.amount, from: transaction.currency)
    }

    /// Transient display copies of `transactions` with `amount` converted and `currency`
    /// set to the display currency. Never saved; lets report code keep summing `.amount`.
    func converted(_ transactions: [Transaction]) -> [Transaction] {
        transactions.map {
            var copy = $0
            copy.amount = amount(of: $0)
            copy.currency = displayCurrency
            return copy
        }
    }

    /// Converts each transaction first, then sums.
    func total(of transactions: [Transaction]) -> Double {
        transactions.reduce(0) { $0 + amount(of: $1) }
    }

    // MARK: - Formatting (display currency)

    /// Formats an amount that is already in the display currency.
    func format(_ amount: Double) -> String {
        CurrencyFormatter.string(amount, currency: displayCurrency)
    }

    /// Signed variant (`+` / `−`) for an amount already in the display currency.
    func formatSigned(_ amount: Double) -> String {
        CurrencyFormatter.signedString(amount, currency: displayCurrency)
    }

    /// Converts a stored amount from `currency` and formats it in the display currency.
    func format(_ amount: Double, from currency: Currency) -> String {
        format(convert(amount, from: currency))
    }

    /// A transaction's amount, converted and formatted (unsigned).
    func format(_ transaction: Transaction) -> String {
        format(amount(of: transaction))
    }
}
