import Foundation

/// The single money formatter. KHR: whole numbers + ៛ suffix. USD: `$` prefix and
/// exactly 2 decimals. Always Latin digits (0-9) in both languages.
enum CurrencyFormatter {
    private static func numberString(_ amount: Double, fractionDigits: Int) -> String {
        let f = NumberFormatter()
        f.locale = Locale(identifier: "en_US_POSIX")
        f.numberStyle = .decimal
        f.usesGroupingSeparator = true
        f.groupingSeparator = ","
        f.groupingSize = 3
        f.decimalSeparator = "."
        f.minimumFractionDigits = fractionDigits
        f.maximumFractionDigits = fractionDigits
        return f.string(from: NSNumber(value: amount)) ?? String(format: "%.\(fractionDigits)f", amount)
    }

    /// Amount rounded to the precision shown for `currency`.
    private static func rounded(_ amount: Double, currency: Currency) -> Double {
        switch currency {
        case .khr: return amount.rounded()
        case .usd: return (amount * 100).rounded() / 100
        }
    }

    static func string(_ amount: Double, currency: Currency) -> String {
        let value = rounded(amount, currency: currency)
        let minus = value < 0 ? "-" : ""
        switch currency {
        case .khr:
            return "\(minus)\(numberString(abs(value), fractionDigits: 0)) ៛"
        case .usd:
            return "\(minus)$\(numberString(abs(value), fractionDigits: 2))"
        }
    }

    /// Signed variant used for profit/loss (prefixes `+` / `−`). Zero (after rounding) is `+`.
    static func signedString(_ amount: Double, currency: Currency) -> String {
        let value = rounded(amount, currency: currency)
        let sign = value < 0 ? "−" : "+"
        return sign + string(abs(value), currency: currency)
    }
}
