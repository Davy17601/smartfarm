import Foundation

/// Helpers for numeric text fields: always Latin digits (0-9), even when Khmer digits
/// (០-៩) are typed or pasted.
enum NumberInput {
    /// Replaces Khmer digits ០-៩ with 0-9.
    static func latinDigits(_ text: String) -> String {
        let map: [Character: Character] = [
            "០": "0", "១": "1", "២": "2", "៣": "3", "៤": "4",
            "៥": "5", "៦": "6", "៧": "7", "៨": "8", "៩": "9"
        ]
        return String(text.map { map[$0] ?? $0 })
    }

    /// Cleans typed/pasted text into `digits[.digits]` with at most `maxFractionDigits`
    /// decimals (0 = whole numbers only). A lone comma followed by 1-2 digits is read as a
    /// decimal separator; other commas are thousands separators and are dropped.
    static func sanitize(_ text: String, maxFractionDigits: Int) -> String {
        var s = latinDigits(text).replacingOccurrences(of: " ", with: "")
        if !s.contains("."), s.filter({ $0 == "," }).count == 1,
           let comma = s.firstIndex(of: ","),
           (1...2).contains(s.distance(from: comma, to: s.endIndex) - 1) {
            s = s.replacingOccurrences(of: ",", with: ".")
        }
        s = s.replacingOccurrences(of: ",", with: "")

        var result = ""
        var seenDot = false
        var fraction = 0
        for ch in s {
            if ch.isASCII && ch.isNumber {
                if seenDot {
                    guard fraction < maxFractionDigits else { continue }
                    fraction += 1
                }
                result.append(ch)
            } else if ch == "." {
                guard maxFractionDigits > 0 else { break }  // whole numbers: drop the fraction
                guard !seenDot else { continue }
                seenDot = true
                result.append(ch)
            }
        }
        return result
    }

    /// Parses sanitized text; nil when empty or not a number.
    static func parse(_ text: String, maxFractionDigits: Int = 2) -> Double? {
        Double(sanitize(text, maxFractionDigits: maxFractionDigits))
    }

    /// Text for an existing stored amount (no trailing ".0"), Latin digits, no separators.
    static func editString(_ amount: Double) -> String {
        var s = String(format: "%.2f", amount)
        while s.hasSuffix("0") { s.removeLast() }
        if s.hasSuffix(".") { s.removeLast() }
        return s
    }
}
