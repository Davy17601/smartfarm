//
//  MonthResultScreen.swift
//  SmartFarm
//

import SwiftUI

enum MonthResultFilter: String, CaseIterable, Identifiable {
    case all
    case income
    case expense

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .all:     return L("finance.monthAll")
        case .income:  return L("finance.income")
        case .expense: return L("finance.expense")
        }
    }
}

struct MonthResultScreen: View {
    @Binding var isPresented: Bool
    let selectedMonth: Date
    let transactions: [Transaction]
    let currency: Currency
    @ObservedObject private var settings = AppSettings.shared

    @State private var filter: MonthResultFilter = .all

    // Colors
    private let pageBackground = Color(red: 0.92, green: 0.96, blue: 0.91) // #EAF4E7
    private let primaryText = Color(red: 0.07, green: 0.09, blue: 0.15) // #111827
    private let brandGreen = Color(red: 0.11, green: 0.42, blue: 0.18) // #1B6B2F
    private let selectedGreen = Color(red: 0.26, green: 0.63, blue: 0.28) // #43A047
    private let incomeGreen = Color(red: 0.08, green: 0.50, blue: 0.24) // #15803D
    private let expenseRed = Color(red: 0.73, green: 0.11, blue: 0.11) // #B91C1C
    private let darkGray = Color(red: 0.12, green: 0.16, blue: 0.22) // #1F2937
    private let grayText = Color(red: 0.29, green: 0.34, blue: 0.39) // #4B5563
    private let dateHeaderBg = Color(red: 0.835, green: 0.910, blue: 0.831) // #D5E8D4

    private var monthTransactions: [Transaction] {
        let calendar = Calendar.current
        return transactions.filter { transaction in
            calendar.isDate(transaction.date, equalTo: selectedMonth, toGranularity: .month)
        }
    }

    private var filteredTransactions: [Transaction] {
        switch filter {
        case .all:
            return monthTransactions
        case .income:
            return monthTransactions.filter { $0.type == .income }
        case .expense:
            return monthTransactions.filter { $0.type == .expense }
        }
    }

    private var groupedTransactions: [(date: Date, transactions: [Transaction])] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: filteredTransactions) { transaction in
            calendar.startOfDay(for: transaction.date)
        }
        return grouped.map { (date: $0.key, transactions: $0.value.sorted { $0.date > $1.date }) }
            .sorted { $0.date > $1.date }
    }

    private var totalIncome: Double {
        CurrencyConverter(displayCurrency: currency, rate: settings.exchangeRate)
            .total(of: monthTransactions.filter { $0.type == .income })
    }

    private var totalExpense: Double {
        CurrencyConverter(displayCurrency: currency, rate: settings.exchangeRate)
            .total(of: monthTransactions.filter { $0.type == .expense })
    }

    private var profit: Double {
        totalIncome - totalExpense
    }

    var body: some View {
        ZStack(alignment: .top) {
            pageBackground.ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                header
                    .padding(.top, 50)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)

                // Filter buttons
                filterButtons
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)

                // Content
                ScrollView {
                    VStack(spacing: 16) {
                        // Summary card
                        summaryCard
                            .padding(.horizontal, 16)

                        // Transaction list
                        transactionList
                            .padding(.horizontal, 16)
                    }
                    .padding(.bottom, 100)
                }
            }
        }
    }

    private var header: some View {
        HStack {
            Button(action: { isPresented = false }) {
                Image(systemName: "xmark")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(brandGreen)
                    .frame(width: 40, height: 40)
                    .background(Color.white)
                    .clipShape(Circle())
                    .shadow(color: Color.black.opacity(0.08), radius: 4, x: 0, y: 2)
            }

            Spacer()

            Text(String(format: L("date.monthTitle"), formattedMonthYear))
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(primaryText)

            Spacer()

            // Invisible spacer to center title
            Color.clear.frame(width: 40, height: 40)
        }
    }

    private var filterButtons: some View {
        HStack(spacing: 8) {
            ForEach(MonthResultFilter.allCases) { filterOption in
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        filter = filterOption
                    }
                }) {
                    Text(filterOption.displayName)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundColor(filter == filterOption ? .white : primaryText)
                        .frame(maxWidth: .infinity)
                        .frame(height: 44)
                        .background(filter == filterOption ? brandGreen : Color.white)
                        .cornerRadius(14)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(filter == filterOption ? Color.clear : Color.gray.opacity(0.2), lineWidth: 1)
                        )
                }
            }
        }
    }

    private var summaryCard: some View {
        VStack(spacing: 12) {
            if filter == .all {
                // All: show income, expense, profit
                HStack(spacing: 12) {
                    summaryItem(label: L("finance.income"), amount: totalIncome, color: incomeGreen)
                    summaryItem(label: L("finance.expense"), amount: totalExpense, color: expenseRed)
                    summaryItem(label: L("finance.profit"), amount: profit, color: darkGray)
                }
            } else if filter == .income {
                // Income only
                VStack(spacing: 8) {
                    Text(CurrencyFormatter.string(totalIncome, currency: currency))
                        .font(.system(size: 28, weight: .bold).monospacedDigit())
                        .foregroundColor(incomeGreen)
                    Text(String(format: L("finance.transactionCount"), filteredTransactions.count))
                        .font(.system(size: 14))
                        .foregroundColor(grayText)
                }
                .frame(maxWidth: .infinity)
                .padding(16)
                .background(Color.white)
                .cornerRadius(18)
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
            } else {
                // Expense only
                VStack(spacing: 8) {
                    Text(CurrencyFormatter.string(totalExpense, currency: currency))
                        .font(.system(size: 28, weight: .bold).monospacedDigit())
                        .foregroundColor(expenseRed)
                    Text(String(format: L("finance.transactionCount"), filteredTransactions.count))
                        .font(.system(size: 14))
                        .foregroundColor(grayText)
                }
                .frame(maxWidth: .infinity)
                .padding(16)
                .background(Color.white)
                .cornerRadius(18)
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
            }
        }
    }

    private func summaryItem(label: String, amount: Double, color: Color) -> some View {
        VStack(spacing: 6) {
            Text(label)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(grayText)
            Text(CurrencyFormatter.string(amount, currency: currency))
                .font(.system(size: 16, weight: .bold).monospacedDigit())
                .foregroundColor(color)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(Color.white)
        .cornerRadius(14)
        .shadow(color: Color.black.opacity(0.05), radius: 6, x: 0, y: 2)
    }

    private var transactionList: some View {
        Group {
            if filteredTransactions.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "doc.text")
                        .font(.system(size: 48))
                        .foregroundColor(grayText.opacity(0.5))
                    Text(L("finance.noTransactionsMonth"))
                        .font(.system(size: 16))
                        .foregroundColor(grayText)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 60)
            } else {
                VStack(spacing: 12) {
                    ForEach(groupedTransactions, id: \.date) { group in
                        VStack(spacing: 0) {
                            // Date header
                            HStack(spacing: 8) {
                                Image(systemName: "calendar")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(primaryText)
                                Text(formattedDateHeader(group.date))
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(primaryText)
                                Spacer()
                            }
                            .padding(10)
                            .background(dateHeaderBg)
                            .cornerRadius(12)

                            // Transactions
                            VStack(spacing: 0) {
                                ForEach(Array(group.transactions.enumerated()), id: \.element.id) { index, transaction in
                                    TransactionRow(transaction: transaction)
                                        .padding(.horizontal, 12)

                                    if index < group.transactions.count - 1 {
                                        Divider()
                                            .padding(.horizontal, 12)
                                    }
                                }
                            }
                            .background(Color.white)
                            .cornerRadius(18)
                            .shadow(color: Color.black.opacity(0.05), radius: 6, x: 0, y: 2)
                        }
                    }
                }
            }
        }
    }

    private var formattedMonthYear: String {
        LocalizedDate.monthNameYearString(selectedMonth)
    }

    private func formattedDateHeader(_ date: Date) -> String {
        LocalizedDate.longDayString(date)
    }
}
