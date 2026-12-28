import SwiftUI

/// "‹  ខែធ្នូ ២០២៦  ›" bar: previous / next month buttons around a localized month label.
/// Shared by the Finance and Dashboard tabs; both bind it to `MonthSelection.selectedMonth`.
struct MonthSelectorBar: View {
    @Binding var selectedMonth: Date

    private let darkText = Color(red: 0.07, green: 0.09, blue: 0.15) // #111827

    var body: some View {
        HStack {
            Button(action: { goToPreviousMonth() }) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(darkText)
            }

            Spacer()

            HStack(spacing: 6) {
                Image(systemName: "calendar")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(darkText)

                Text(LocalizedDate.monthYearString(selectedMonth))
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(darkText)
            }

            Spacer()

            Button(action: { goToNextMonth() }) {
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(darkText)
            }
        }
        .padding(.horizontal, 12)
        .frame(height: 36)
        .background(Color.white)
        .cornerRadius(Theme.Radius.card)
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
    }

    private func goToPreviousMonth() {
        if let newDate = Calendar.current.date(byAdding: .month, value: -1, to: selectedMonth) {
            withAnimation(.easeInOut(duration: 0.3)) {
                selectedMonth = newDate
            }
        }
    }

    private func goToNextMonth() {
        if let newDate = Calendar.current.date(byAdding: .month, value: 1, to: selectedMonth) {
            withAnimation(.easeInOut(duration: 0.3)) {
                selectedMonth = newDate
            }
        }
    }
}
