//
//  MonthPickerSheet.swift
//  SmartFarm
//

import SwiftUI

/// Bottom-sheet month picker (dimmed overlay, year selector, 3-column month grid).
/// Same look and behaviour as the Finance tab's month picker. Present it as an overlay,
/// e.g. `if showing { MonthPickerSheet(...) }`, and toggle `showing` inside `withAnimation`.
struct MonthPickerSheet: View {
    @Binding var selectedMonth: Date
    @Binding var isPresented: Bool
    let transactions: [Transaction]
    let hint: String

    @State private var tempSelectedMonth: Date
    @State private var displayedYear: Int

    private let darkText = Color(red: 0.07, green: 0.09, blue: 0.15) // #111827
    private let grayText = Color(red: 0.29, green: 0.34, blue: 0.39) // #4B5563
    private let greenDark = Color(red: 0.18, green: 0.49, blue: 0.20) // #2E7D32
    private let greenMedium = Color(red: 0.26, green: 0.63, blue: 0.28) // #43A047

    init(selectedMonth: Binding<Date>, isPresented: Binding<Bool>, transactions: [Transaction], hint: String) {
        self._selectedMonth = selectedMonth
        self._isPresented = isPresented
        self.transactions = transactions
        self.hint = hint
        self._tempSelectedMonth = State(initialValue: selectedMonth.wrappedValue)
        self._displayedYear = State(initialValue: Calendar.current.component(.year, from: selectedMonth.wrappedValue))
    }

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Dim background
                Color.black.opacity(0.35)
                    .ignoresSafeArea()
                    .onTapGesture { close() }

                // Bottom panel
                VStack(spacing: 0) {
                    Spacer()

                    ScrollView {
                        VStack(spacing: 0) {
                            // Handle bar
                            RoundedRectangle(cornerRadius: 2.5)
                                .fill(Color.gray.opacity(0.4))
                                .frame(width: 40, height: 5)
                                .padding(.top, 12)
                                .padding(.bottom, 12)

                            // Header row
                            HStack {
                                Button(action: { close() }) {
                                    Text(L("common.cancel"))
                                        .font(.system(size: 15, weight: .semibold))
                                        .foregroundColor(greenDark)
                                }

                                Spacer()

                                Text(L("common.chooseMonth"))
                                    .font(.system(size: 17, weight: .bold))
                                    .foregroundColor(darkText)

                                Spacer()

                                // Invisible spacer for centering
                                Text(L("common.cancel"))
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(.clear)
                            }
                            .padding(.horizontal, 20)
                            .padding(.bottom, 12)

                            yearSelector
                                .padding(.horizontal, 20)
                                .padding(.bottom, 12)

                            monthGrid
                                .padding(.horizontal, 20)
                                .padding(.bottom, 12)

                            // "This month" button
                            Button(action: { jumpToCurrentMonth() }) {
                                Text(L("common.thisMonth"))
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(greenMedium)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 50)
                                    .background(Color.white)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 14)
                                            .stroke(greenMedium, lineWidth: 1.5)
                                    )
                                    .cornerRadius(14)
                            }
                            .padding(.horizontal, 20)
                            .padding(.bottom, 12)

                            // "OK" button
                            Button(action: { applySelection() }) {
                                Text(L("common.ok"))
                                    .font(.system(size: 17, weight: .bold))
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 52)
                                    .background(greenDark)
                                    .cornerRadius(14)
                            }
                            .padding(.horizontal, 20)
                            .padding(.bottom, 12)

                            // Caption
                            Text(hint)
                                .font(.system(size: 13))
                                .foregroundColor(grayText)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 20)
                                .padding(.bottom, 16 + geometry.safeAreaInsets.bottom)
                        }
                    }
                    .background(Color.white)
                    .cornerRadius(28, corners: [.topLeft, .topRight])
                    .frame(maxHeight: geometry.size.height - geometry.safeAreaInsets.top - 80)
                }
            }
        }
        .ignoresSafeArea()
        .transition(.move(edge: .bottom))
    }

    // MARK: - Year selector

    private var yearSelector: some View {
        let yearRange = self.yearRange

        return HStack {
            Button(action: {
                if yearRange.contains(displayedYear - 1) { displayedYear -= 1 }
            }) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(darkText)
                    .frame(width: 40, height: 40)
            }
            .disabled(!yearRange.contains(displayedYear - 1))
            .opacity(yearRange.contains(displayedYear - 1) ? 1 : 0.3)

            Spacer()

            Text(LocalizedDate.localizedDigits("\(displayedYear)"))
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(darkText)

            Spacer()

            Button(action: {
                if yearRange.contains(displayedYear + 1) { displayedYear += 1 }
            }) {
                Image(systemName: "chevron.right")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(darkText)
                    .frame(width: 40, height: 40)
            }
            .disabled(!yearRange.contains(displayedYear + 1))
            .opacity(yearRange.contains(displayedYear + 1) ? 1 : 0.3)
        }
    }

    // MARK: - Month grid

    private var monthGrid: some View {
        LazyVGrid(columns: [
            GridItem(.flexible(), spacing: 12),
            GridItem(.flexible(), spacing: 12),
            GridItem(.flexible(), spacing: 12)
        ], spacing: 10) {
            ForEach(0..<12, id: \.self) { monthIndex in
                monthButton(for: monthIndex)
            }
        }
    }

    private func monthButton(for monthIndex: Int) -> some View {
        let calendar = Calendar.current
        let components = DateComponents(year: displayedYear, month: monthIndex + 1, day: 1)
        guard let monthDate = calendar.date(from: components) else {
            return AnyView(EmptyView())
        }

        let isSelected = calendar.isDate(tempSelectedMonth, equalTo: monthDate, toGranularity: .month)
        let isFuture = isFutureMonth(monthDate)
        let hasTransactions = monthHasTransactions(monthDate)

        return AnyView(
            Button(action: {
                if !isFuture { tempSelectedMonth = monthDate }
            }) {
                VStack(spacing: 6) {
                    Text(LocalizedDate.monthName(monthIndex + 1, short: true))
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(isSelected ? .white : darkText)

                    // Transaction indicator dot
                    if hasTransactions {
                        Circle()
                            .fill(isSelected ? Color.white : greenMedium)
                            .frame(width: 6, height: 6)
                    } else {
                        Color.clear.frame(width: 6, height: 6)
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 48)
                .background(
                    isSelected ?
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(red: 0.11, green: 0.42, blue: 0.18),
                                greenMedium
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ) :
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(red: 0.95, green: 0.95, blue: 0.95),
                                Color(red: 0.95, green: 0.95, blue: 0.95)
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                )
                .cornerRadius(14)
                .opacity(isFuture ? 0.35 : 1.0)
            }
            .disabled(isFuture)
        )
    }

    // MARK: - Helpers

    private var yearRange: ClosedRange<Int> {
        let calendar = Calendar.current
        let currentYear = calendar.component(.year, from: Date())

        let oldestYear: Int
        if let oldest = transactions.min(by: { $0.date < $1.date }) {
            oldestYear = calendar.component(.year, from: oldest.date)
        } else {
            oldestYear = currentYear - 2
        }

        return min(oldestYear, currentYear - 2)...currentYear
    }

    private func isFutureMonth(_ date: Date) -> Bool {
        let calendar = Calendar.current
        let d = calendar.dateComponents([.year, .month], from: date)
        let n = calendar.dateComponents([.year, .month], from: Date())

        guard let dy = d.year, let dm = d.month, let ny = n.year, let nm = n.month else { return false }
        return dy > ny || (dy == ny && dm > nm)
    }

    private func monthHasTransactions(_ monthDate: Date) -> Bool {
        let calendar = Calendar.current
        return transactions.contains { calendar.isDate($0.date, equalTo: monthDate, toGranularity: .month) }
    }

    private func jumpToCurrentMonth() {
        let now = Date()
        tempSelectedMonth = now
        displayedYear = Calendar.current.component(.year, from: now)
    }

    private func applySelection() {
        selectedMonth = tempSelectedMonth
        close()
    }

    private func close() {
        withAnimation(.easeInOut(duration: 0.28)) {
            isPresented = false
        }
    }
}
