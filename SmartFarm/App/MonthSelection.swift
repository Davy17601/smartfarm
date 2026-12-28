import Foundation

/// The month currently being viewed. Owned by `AppEnvironment` and injected as an
/// environment object so the Dashboard and Finance tabs always show the same month.
final class MonthSelection: ObservableObject {
    @Published var selectedMonth: Date = Date()
}
