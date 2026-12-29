import Foundation
import Combine

/// App-wide user preferences (persisted in `UserDefaults`). Injected via
/// `.environmentObject`; views observing it re-render when a value changes.
final class AppSettings: ObservableObject {
    static let shared = AppSettings()

    private static let currencyKey = "displayCurrency"

    /// Currency used for all aggregate totals (summary cards, dashboard, reports).
    /// Per-transaction currency is unaffected. Default: KHR.
    @Published var displayCurrency: Currency {
        didSet {
            UserDefaults.standard.set(displayCurrency.rawValue, forKey: Self.currencyKey)
        }
    }

    private static let exchangeRateKey = "exchangeRateKHRPerUSD"
    static let defaultExchangeRate: Double = 4100

    /// Riel per 1 US dollar. The single source of truth for display-only
    /// conversion (see `CurrencyConverter`). Always a finite value > 0.
    @Published private(set) var exchangeRate: Double

    /// Updates the exchange rate. Rejects zero, negative and non-finite values
    /// (returns `false` and leaves the stored rate unchanged).
    @discardableResult
    func updateExchangeRate(_ value: Double) -> Bool {
        guard value.isFinite, value > 0 else { return false }
        exchangeRate = value
        UserDefaults.standard.set(value, forKey: Self.exchangeRateKey)
        return true
    }

    /// Converter bound to the current display currency and exchange rate.
    var converter: CurrencyConverter {
        CurrencyConverter(displayCurrency: displayCurrency, rate: exchangeRate)
    }

    private init() {
        let saved = UserDefaults.standard.string(forKey: Self.currencyKey)
        self.displayCurrency = Currency(rawValue: saved ?? "") ?? .khr
        let savedRate = UserDefaults.standard.double(forKey: Self.exchangeRateKey)
        self.exchangeRate = savedRate > 0 ? savedRate : Self.defaultExchangeRate
    }
}
