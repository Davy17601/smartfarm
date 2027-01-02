import SwiftUI

/// Comprehensive detailed report screen with multiple time periods and daily breakdowns
struct DetailedReportView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject private var settings: AppSettings
    let repository: TransactionRepositoryProtocol

    @State private var selectedPeriod: TimePeriod = .thirtyDays
    @State private var selectedChartType: ChartType = .income
    /// Month the analysis window ends in (local to this screen; defaults to the current month).
    @State private var selectedMonth = Date()
    @State private var showingMonthPicker = false

    private var isCurrentMonthSelected: Bool {
        Calendar.current.isDate(selectedMonth, equalTo: Date(), toGranularity: .month)
    }

    /// `anchor` moved back by the length of `period`.
    private func shiftedBack(_ anchor: Date, by period: TimePeriod) -> Date {
        let calendar = Calendar.current
        switch period {
        case .sevenDays: return calendar.date(byAdding: .day, value: -7, to: anchor) ?? anchor
        case .thirtyDays: return calendar.date(byAdding: .day, value: -30, to: anchor) ?? anchor
        case .threeMonths: return calendar.date(byAdding: .month, value: -3, to: anchor) ?? anchor
        case .oneYear: return calendar.date(byAdding: .year, value: -1, to: anchor) ?? anchor
        }
    }

    /// Analysis window: the selected period ending at the last moment of `selectedMonth`,
    /// or at `now` for the current month (and for any future month, as a safeguard).
    private func analysisWindow(now: Date) -> (start: Date, end: Date) {
        let calendar = Calendar.current

        guard let interval = calendar.dateInterval(of: .month, for: selectedMonth),
              interval.end <= now else {
            // Current month: unchanged behaviour (period length back from now)
            return (shiftedBack(now, by: selectedPeriod), now)
        }

        // Past month: end on its last day; start on the first full day of the period
        let end = interval.end.addingTimeInterval(-1)
        let back = shiftedBack(calendar.startOfDay(for: end), by: selectedPeriod)
        let start = calendar.date(byAdding: .day, value: 1, to: back) ?? back
        return (start, end)
    }

    // Computed data for selected period
    private var periodData: PeriodData {
        let now = Date()
        let transactions = settings.converter.converted(repository.fetchAll())

        // Calculate date range for selected period and month
        let window = analysisWindow(now: now)
        let periodStart = window.start
        let periodEnd = window.end

        // Filter transactions for the window
        let periodTx = transactions.filter {
            $0.date >= periodStart && $0.date <= periodEnd
        }

        // Calculate totals for current period
        let income = periodTx.filter { $0.type == .income }.reduce(0) { $0 + $1.amount }
        let expense = periodTx.filter { $0.type == .expense }.reduce(0) { $0 + $1.amount }
        let profit = income - expense

        // Category breakdown for donut chart
        let expenses = periodTx.filter { $0.type == .expense }
        let total = expenses.reduce(0.0) { $0 + $1.amount }

        var categoryTotals: [String: Double] = [:]
        for tx in expenses {
            let localizedName = TransactionCategory.localizedName(for: tx.category)
            categoryTotals[localizedName, default: 0] += tx.amount
        }

        let allCategories = categoryTotals.map { category, amount in
            CategoryBreakdown(
                category: category,
                amount: amount,
                percentage: total > 0 ? (amount / total) * 100 : 0
            )
        }.sorted { $0.amount > $1.amount }

        // Limit to top 5, group the rest as "Other"
        let topCategories: [CategoryBreakdown]
        if allCategories.count <= 5 {
            topCategories = allCategories
        } else {
            let top5 = Array(allCategories.prefix(5))
            let others = Array(allCategories.dropFirst(5))
            let otherTotal = others.reduce(0.0) { $0 + $1.amount }
            let otherPercentage = total > 0 ? (otherTotal / total) * 100 : 0

            if otherTotal > 0 {
                topCategories = top5 + [CategoryBreakdown(
                    category: L("category.other"),
                    amount: otherTotal,
                    percentage: otherPercentage
                )]
            } else {
                topCategories = top5
            }
        }

        // Chart buckets - grouped by period
        let chartBuckets = computeChartBuckets(transactions: periodTx, start: periodStart, end: periodEnd, period: selectedPeriod)

        // Daily breakdown
        let dailyBreakdown = computeDailyBreakdown(transactions: periodTx, start: periodStart, end: periodEnd)

        // Category profit breakdown (shares of income / expense of the period)
        let categoryProfitBreakdown = CategoryProfit.breakdown(of: periodTx)

        return PeriodData(
            periodStart: periodStart,
            periodEnd: periodEnd,
            income: income,
            expense: expense,
            profit: profit,
            categoryBreakdown: topCategories,
            chartBuckets: chartBuckets,
            dailyBreakdown: dailyBreakdown,
            categoryProfitBreakdown: categoryProfitBreakdown,
            allTransactions: periodTx
        )
    }

    var body: some View {
        ZStack {
            // Page background - same as Settings and Reports
            Color(red: 0.92, green: 0.96, blue: 0.91) // #EAF4E7
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: Theme.Spacing.m) {
                    // 1. Header
                    header

                    // 2. Period Selector
                    periodSelector

                    // 3. Date Range Card
                    dateRangeCard

                    // 4. Three Summary Cards
                    summaryCards

                    // 5. Donut Chart - សង្ខេបតាមប្រភេទ
                    donutChartSection

                    // 6. Bar Chart with Segmented Control
                    barChartSection

                    // 7. Daily Report Section
                    dailyReportSection

                    // 8. Category Analysis (reused from ProfitAnalysisView)
                    categoryAnalysisSection
                }
                .padding(Theme.Spacing.m)
                .padding(.bottom, 60)
            }

            // Month picker overlay
            if showingMonthPicker {
                MonthPickerSheet(
                    selectedMonth: $selectedMonth,
                    isPresented: $showingMonthPicker,
                    transactions: repository.fetchAll(),
                    hint: L("reports.monthPickerHint")
                )
                .zIndex(1)
            }
        }
        .navigationBarHidden(true)
    }

    // MARK: - Header

    private var header: some View {
        HStack(spacing: Theme.Spacing.s) {
            Button(action: { presentationMode.wrappedValue.dismiss() }) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(Theme.primaryText)
                    .frame(width: 36, height: 36)
            }

            Text(L("reports.detailedReport"))
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(Theme.primaryText)

            Spacer()
        }
        .padding(.top, Theme.Spacing.s)
    }

    // MARK: - Period Selector

    private var periodSelector: some View {
        HStack(spacing: 8) {
            ForEach(TimePeriod.allCases, id: \.self) { period in
                periodButton(period: period)
            }
        }
        .padding(4)
        .background(Color.white)
        .cornerRadius(18)
        .shadow(color: Color.black.opacity(0.08), radius: 10, x: 0, y: 3)
    }

    private func periodButton(period: TimePeriod) -> some View {
        Button(action: { selectedPeriod = period }) {
            Text(period.displayName)
                .font(.system(size: 12, weight: selectedPeriod == period ? .semibold : .regular))
                .foregroundColor(selectedPeriod == period ? .white : Theme.secondaryText)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(selectedPeriod == period ? Color(red: 0.12, green: 0.48, blue: 0.20) : Color.clear)
                .cornerRadius(8)
        }
    }

    // MARK: - Date Range Card

    private var dateRangeCard: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.s) {
            Button(action: {
                withAnimation(.easeInOut(duration: 0.28)) {
                    showingMonthPicker = true
                }
            }) {
                HStack(spacing: Theme.Spacing.s) {
                    Image(systemName: "calendar")
                        .font(.system(size: 18))
                        .foregroundColor(Theme.brand)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(formatDateRange())
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Theme.primaryText)

                        // Month the window ends in
                        Text(LocalizedDate.monthNameYearString(selectedMonth))
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(Theme.brand)
                    }

                    Spacer()

                    Image(systemName: "chevron.down")
                        .font(.system(size: 12))
                        .foregroundColor(Theme.secondaryText)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(PlainButtonStyle())

            // Way back to the current month
            if !isCurrentMonthSelected {
                Button(action: { selectedMonth = Date() }) {
                    HStack(spacing: 4) {
                        Image(systemName: "arrow.uturn.backward")
                            .font(.system(size: 11, weight: .semibold))
                        Text(L("common.thisMonth"))
                            .font(.system(size: 12, weight: .semibold))
                    }
                    .foregroundColor(Theme.brand)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Theme.brand, lineWidth: 1)
                    )
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Theme.Spacing.m)
        .background(Color.white)
        .cornerRadius(18)
        .shadow(color: Color.black.opacity(0.08), radius: 10, x: 0, y: 3)
    }

    private func formatDateRange() -> String {
        let data = periodData
        let startStr = LocalizedDate.string(data.periodStart, format: "d MMMM yyyy")
        let endStr = LocalizedDate.string(data.periodEnd, format: "d MMMM yyyy")

        return String(format: L("reports.dateRange"), startStr, endStr)
    }

    // MARK: - Summary Cards

    private var summaryCards: some View {
        let data = periodData
        let badges = SummaryPercentBadges(income: data.income, expense: data.expense)

        return HStack(spacing: Theme.Spacing.s) {
            summaryCard(
                title: L("finance.income"),
                amount: data.income,
                backgroundColor: Color(red: 0.18, green: 0.62, blue: 0.27),
                badge: badges.income,
                isExpense: false
            )

            summaryCard(
                title: L("finance.expense"),
                amount: data.expense,
                backgroundColor: Color(red: 0.85, green: 0.23, blue: 0.23),
                badge: badges.expense,
                isExpense: true
            )

            summaryCard(
                title: L("finance.profit"),
                amount: data.profit,
                backgroundColor: data.profit >= 0 ? Color(red: 0.19, green: 0.44, blue: 0.84) : Color(red: 0.85, green: 0.23, blue: 0.23),
                badge: badges.profit,
                isExpense: false
            )
        }
    }

    private func summaryCard(title: String, amount: Double, backgroundColor: Color, badge: PercentBadge, isExpense: Bool) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(.white.opacity(0.9))

            Text(CurrencyFormatter.string(amount, currency: settings.displayCurrency))
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(.white)
                .lineLimit(1)
                .minimumScaleFactor(0.8)

            PercentBadgeView(badge: badge, isExpense: isExpense, onDark: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Theme.Spacing.s)
        .background(backgroundColor)
        .cornerRadius(12)
    }

    // MARK: - Donut Chart Section

    private var donutChartSection: some View {
        let breakdown = periodData.categoryBreakdown
        let slices = breakdown.enumerated().map { index, item in
            PieSliceData(
                category: item.category,
                amount: item.amount,
                percentage: item.percentage,
                color: categoryColor(for: index)
            )
        }

        return VStack(alignment: .leading, spacing: Theme.Spacing.s) {
            Text(L("reports.categorySummary"))
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(Color(red: 0.07, green: 0.09, blue: 0.15)) // #111827

            if !slices.isEmpty {
                FarmCard {
                    HStack(alignment: .top, spacing: Theme.Spacing.m) {
                        // Donut chart on the left
                        ZStack {
                            ForEach(Array(slices.enumerated()), id: \.element.id) { index, slice in
                                PieSlice(
                                    startAngle: startAngle(for: index, slices: slices),
                                    endAngle: endAngle(for: index, slices: slices),
                                    color: slice.color
                                )
                            }

                            // Donut hole with total
                            VStack(spacing: 2) {
                                Text(CurrencyFormatter.string(periodData.expense, currency: settings.displayCurrency))
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundColor(Theme.primaryText)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.6)
                            }
                            .frame(width: 70, height: 70)
                            .background(Color(.systemBackground))
                            .clipShape(Circle())
                        }
                        .frame(width: 140, height: 140)

                        // Legend on the right
                        VStack(alignment: .leading, spacing: 10) {
                            ForEach(slices) { slice in
                                HStack(spacing: 6) {
                                    Circle()
                                        .fill(slice.color)
                                        .frame(width: 10, height: 10)

                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(slice.category.isEmpty ? "-" : slice.category)
                                            .font(.system(size: 12, weight: .medium))
                                            .foregroundColor(Theme.primaryText)
                                            .lineLimit(1)
                                        Text("\(Int(slice.percentage))%")
                                            .font(.system(size: 10))
                                            .foregroundColor(Theme.secondaryText)
                                    }
                                }
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .padding(Theme.Spacing.m)
                }
            } else {
                FarmCard {
                    Text(L("reports.noData"))
                        .foregroundColor(Theme.secondaryText)
                        .padding(Theme.Spacing.m)
                }
            }
        }
    }

    private func startAngle(for index: Int, slices: [PieSliceData]) -> Angle {
        let total = slices.prefix(index).reduce(0.0) { $0 + $1.percentage }
        return .degrees(total * 3.6 - 90)
    }

    private func endAngle(for index: Int, slices: [PieSliceData]) -> Angle {
        let total = slices.prefix(index + 1).reduce(0.0) { $0 + $1.percentage }
        return .degrees(total * 3.6 - 90)
    }

    // MARK: - Bar Chart Section

    private var barChartSection: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.s) {
            Text(L("reports.incomeExpenseChart"))
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(Color(red: 0.07, green: 0.09, blue: 0.15)) // #111827

            // Segmented control
            HStack(spacing: 0) {
                chartTypeButton(type: .income)
                chartTypeButton(type: .expense)
                chartTypeButton(type: .profit)
            }
            .padding(4)
            .background(Color.white)
            .cornerRadius(18)
            .shadow(color: Color.black.opacity(0.08), radius: 10, x: 0, y: 3)

            // Bar chart
            FarmCard {
                VStack(spacing: Theme.Spacing.s) {
                    DetailedBarChartView(
                        buckets: periodData.chartBuckets,
                        chartType: selectedChartType,
                        currency: settings.displayCurrency,
                        period: selectedPeriod
                    )
                    .frame(height: 180)
                    .padding(Theme.Spacing.s)

                    // Top categories summary
                    topCategoriesSummary
                }
            }
        }
    }

    private func chartTypeButton(type: ChartType) -> some View {
        Button(action: { selectedChartType = type }) {
            Text(type.displayName)
                .font(.system(size: 12, weight: selectedChartType == type ? .semibold : .regular))
                .foregroundColor(selectedChartType == type ? .white : Theme.secondaryText)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(selectedChartType == type ? Color(red: 0.12, green: 0.48, blue: 0.20) : Color.clear)
                .cornerRadius(8)
        }
    }

    private var topCategoriesSummary: some View {
        let transactions = periodData.allTransactions
        var categoryTotals: [String: Double] = [:]

        // Compute top categories based on selected chart type
        switch selectedChartType {
        case .income:
            let incomeTx = transactions.filter { $0.type == .income }
            for tx in incomeTx {
                let name = TransactionCategory.localizedName(for: tx.category)
                categoryTotals[name, default: 0] += tx.amount
            }
        case .expense:
            let expenseTx = transactions.filter { $0.type == .expense }
            for tx in expenseTx {
                let name = TransactionCategory.localizedName(for: tx.category)
                categoryTotals[name, default: 0] += tx.amount
            }
        case .profit:
            // For profit, show top profit category and top expense category
            var profitByCategory: [String: Double] = [:]
            let incomeByCategory = Dictionary(grouping: transactions.filter { $0.type == .income }) { TransactionCategory.stableID(for: $0.category) }
            let expenseByCategory = Dictionary(grouping: transactions.filter { $0.type == .expense }) { TransactionCategory.stableID(for: $0.category) }

            let allCategories = Set(incomeByCategory.keys).union(Set(expenseByCategory.keys))
            for category in allCategories {
                let income = incomeByCategory[category]?.reduce(0) { $0 + $1.amount } ?? 0
                let expense = expenseByCategory[category]?.reduce(0) { $0 + $1.amount } ?? 0
                let name = TransactionCategory.localizedName(for: category)
                profitByCategory[name] = income - expense
            }
            categoryTotals = profitByCategory
        }

        let topCategories = categoryTotals.sorted { $0.value > $1.value }.prefix(3)

        return VStack(spacing: 6) {
            ForEach(Array(topCategories), id: \.key) { category, amount in
                HStack(spacing: 8) {
                    Circle()
                        .fill(categoryColorForName(category))
                        .frame(width: 8, height: 8)

                    Text(category)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(Theme.primaryText)

                    Spacer()

                    Text(CurrencyFormatter.string(amount, currency: settings.displayCurrency))
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(Theme.secondaryText)
                }
            }
        }
        .padding(.horizontal, Theme.Spacing.m)
        .padding(.bottom, Theme.Spacing.s)
    }

    private func categoryColorForName(_ name: String) -> Color {
        let hash = abs(name.hashValue)
        let colors: [Color] = [
            Color(red: 0.58, green: 0.40, blue: 0.74),
            Color(red: 0.95, green: 0.42, blue: 0.42),
            Color(red: 0.20, green: 0.60, blue: 0.86),
            Color(red: 0.35, green: 0.71, blue: 0.40),
            Color(red: 0.98, green: 0.74, blue: 0.20),
            Color(red: 0.93, green: 0.49, blue: 0.68)
        ]
        return colors[hash % colors.count]
    }

    // MARK: - Daily Report Section

    private var dailyReportSection: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.m) {
            Text(L("reports.dailyReport"))
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(Color(red: 0.07, green: 0.09, blue: 0.15)) // #111827

            let dailyGroups = periodData.dailyBreakdown.filter { $0.hasTransactions }

            if dailyGroups.isEmpty {
                FarmCard {
                    VStack(spacing: Theme.Spacing.s) {
                        Image(systemName: "calendar.badge.exclamationmark")
                            .font(.system(size: 36))
                            .foregroundColor(Theme.secondaryText.opacity(0.5))
                        Text(L("reports.noDataPeriod"))
                            .font(.system(size: 14))
                            .foregroundColor(Theme.secondaryText)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(Theme.Spacing.l)
                }
            } else {
                ForEach(dailyGroups) { daily in
                    dailyCard(daily: daily)
                }
            }
        }
    }

    private func dailyCard(daily: DailyBreakdown) -> some View {
        FarmCard {
            VStack(alignment: .leading, spacing: Theme.Spacing.s) {
                // Date header
                Text(formatDayDate(daily.date))
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(Theme.primaryText)

                // Three figures in a row
                HStack(spacing: Theme.Spacing.s) {
                    dailySummaryItem(
                        label: L("finance.income"),
                        amount: daily.income,
                        color: .green
                    )
                    dailySummaryItem(
                        label: L("finance.expense"),
                        amount: daily.expense,
                        color: .red
                    )
                    dailySummaryItem(
                        label: L("finance.profit"),
                        amount: daily.profit,
                        color: daily.profit >= 0 ? .green : .red
                    )
                }

                // Transaction list
                if !daily.transactions.isEmpty {
                    Divider()
                        .padding(.vertical, 4)

                    VStack(spacing: 8) {
                        ForEach(daily.transactions) { tx in
                            transactionRow(tx: tx)
                        }
                    }
                }
            }
            .padding(Theme.Spacing.m)
        }
    }

    private func dailySummaryItem(label: String, amount: Double, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.system(size: 10))
                .foregroundColor(Theme.secondaryText)
            Text(CurrencyFormatter.string(amount, currency: settings.displayCurrency))
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(color)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(8)
        .background(color.opacity(0.1))
        .cornerRadius(8)
    }

    private func transactionRow(tx: Transaction) -> some View {
        HStack(spacing: Theme.Spacing.s) {
            VStack(alignment: .leading, spacing: 2) {
                Text(TransactionCategory.localizedName(for: tx.category))
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(Theme.primaryText)
                if !tx.note.isEmpty {
                    Text(tx.note)
                        .font(.system(size: 11))
                        .foregroundColor(Theme.secondaryText)
                        .lineLimit(1)
                }
            }

            Spacer()

            Text("\(tx.type == .income ? "+" : "-")\(CurrencyFormatter.string(tx.amount, currency: tx.currency))")
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(tx.type == .income ? .green : .red)
        }
    }

    private func formatDayDate(_ date: Date) -> String {
        return LocalizedDate.longDayString(date, dayOf: true)
    }

    // MARK: - Category Analysis Section (reused from ProfitAnalysisView)

    private var categoryAnalysisSection: some View {
        let topCategories = Array(periodData.categoryProfitBreakdown.prefix(5))

        return VStack(alignment: .leading, spacing: Theme.Spacing.m) {
            Text(L("reports.profitByCategory"))
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(Color(red: 0.07, green: 0.09, blue: 0.15)) // #111827

            if !topCategories.isEmpty {
                VStack(spacing: Theme.Spacing.m) {
                    ForEach(Array(topCategories.enumerated()), id: \.element.category) { index, category in
                        categoryRow(category: category, color: categoryColor(for: index))
                    }
                }
                .padding(Theme.Spacing.m)
                .background(Theme.cardBackground)
                .cornerRadius(12)
            } else {
                Text(L("reports.noCategoryData"))
                    .font(.system(size: 14))
                    .foregroundColor(Theme.secondaryText)
                    .frame(maxWidth: .infinity)
                    .padding(Theme.Spacing.l)
                    .background(Theme.cardBackground)
                    .cornerRadius(12)
            }
        }
    }

    private func categoryRow(category: CategoryProfit, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Circle()
                    .fill(color)
                    .frame(width: 10, height: 10)

                Text(category.category.isEmpty ? "-" : category.category)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Theme.primaryText)

                Spacer()

                VStack(alignment: .trailing, spacing: 2) {
                    Text(CurrencyFormatter.string(category.amount, currency: settings.displayCurrency))
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Theme.primaryText)
                    Text("(\(Int(category.percentage))%)")
                        .font(.system(size: 11))
                        .foregroundColor(Theme.secondaryText)
                }
            }

            // Progress bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color.gray.opacity(0.2))
                        .frame(height: 6)
                        .cornerRadius(3)

                    Rectangle()
                        .fill(color)
                        .frame(width: max(0, min(geometry.size.width, geometry.size.width * CGFloat(category.percentage / 100))), height: 6)
                        .cornerRadius(3)
                }
            }
            .frame(height: 6)
        }
    }

    // MARK: - Helper Functions

    private func categoryColor(for index: Int) -> Color {
        let colors: [Color] = [
            Color(red: 0.58, green: 0.40, blue: 0.74), // Purple
            Color(red: 0.95, green: 0.42, blue: 0.42), // Red
            Color(red: 0.20, green: 0.60, blue: 0.86), // Blue
            Color(red: 0.35, green: 0.71, blue: 0.40), // Green
            Color(red: 0.98, green: 0.74, blue: 0.20), // Orange/Gold
            Color(red: 0.93, green: 0.49, blue: 0.68)  // Pink
        ]
        return colors[index % colors.count]
    }

    private func computeDailyBreakdown(transactions: [Transaction], start: Date, end: Date) -> [DailyBreakdown] {
        let calendar = Calendar.current
        var dailyMap: [Date: [Transaction]] = [:]

        // Group transactions by day
        for tx in transactions {
            let dayStart = calendar.startOfDay(for: tx.date)
            dailyMap[dayStart, default: []].append(tx)
        }

        // Create daily breakdown sorted by date (newest first)
        return dailyMap.map { date, txs in
            let income = txs.filter { $0.type == .income }.reduce(0) { $0 + $1.amount }
            let expense = txs.filter { $0.type == .expense }.reduce(0) { $0 + $1.amount }
            return DailyBreakdown(
                date: date,
                income: income,
                expense: expense,
                profit: income - expense,
                transactions: txs.sorted { $0.date > $1.date }
            )
        }.sorted { $0.date > $1.date }
    }

    private func computeChartBuckets(transactions: [Transaction], start: Date, end: Date, period: TimePeriod) -> [ChartBucket] {
        let calendar = Calendar.current
        var buckets: [ChartBucket] = []

        switch period {
        case .sevenDays:
            // Daily buckets (7 bars)
            for dayOffset in 0..<7 {
                guard let bucketDate = calendar.date(byAdding: .day, value: -dayOffset, to: end) else { continue }
                let dayStart = calendar.startOfDay(for: bucketDate)
                guard let dayEnd = calendar.date(byAdding: .day, value: 1, to: dayStart) else { continue }

                let bucketTx = transactions.filter { $0.date >= dayStart && $0.date < dayEnd }
                let income = bucketTx.filter { $0.type == .income }.reduce(0) { $0 + $1.amount }
                let expense = bucketTx.filter { $0.type == .expense }.reduce(0) { $0 + $1.amount }

                let label = LocalizedDate.string(bucketDate, format: "d")

                buckets.append(ChartBucket(
                    label: label,
                    income: income,
                    expense: expense,
                    profit: income - expense,
                    startDate: dayStart
                ))
            }

        case .thirtyDays:
            // Weekly buckets (~4-5 bars)
            var currentWeekStart = calendar.startOfDay(for: end)
            for _ in 0..<5 {
                guard let weekStart = calendar.date(byAdding: .day, value: -6, to: currentWeekStart) else { break }
                let weekEnd = currentWeekStart

                let bucketTx = transactions.filter { $0.date >= weekStart && $0.date <= weekEnd }
                let income = bucketTx.filter { $0.type == .income }.reduce(0) { $0 + $1.amount }
                let expense = bucketTx.filter { $0.type == .expense }.reduce(0) { $0 + $1.amount }

                let startLabel = LocalizedDate.string(weekStart, format: "d")
                let endLabel = LocalizedDate.string(weekEnd, format: "d")
                let label = "\(startLabel)-\(endLabel)"

                buckets.append(ChartBucket(
                    label: label,
                    income: income,
                    expense: expense,
                    profit: income - expense,
                    startDate: weekStart
                ))

                currentWeekStart = calendar.date(byAdding: .day, value: -7, to: currentWeekStart) ?? weekStart
            }

        case .threeMonths:
            // Monthly buckets (3 bars)
            for monthOffset in 0..<3 {
                guard let monthDate = calendar.date(byAdding: .month, value: -monthOffset, to: end) else { continue }
                guard let monthInterval = calendar.dateInterval(of: .month, for: monthDate) else { continue }

                let bucketTx = transactions.filter { $0.date >= monthInterval.start && $0.date < monthInterval.end }
                let income = bucketTx.filter { $0.type == .income }.reduce(0) { $0 + $1.amount }
                let expense = bucketTx.filter { $0.type == .expense }.reduce(0) { $0 + $1.amount }

                let label = LocalizedDate.monthName(Calendar.current.component(.month, from: monthDate) , short: true)

                buckets.append(ChartBucket(
                    label: label,
                    income: income,
                    expense: expense,
                    profit: income - expense,
                    startDate: monthInterval.start
                ))
            }

        case .oneYear:
            // Monthly buckets (12 bars)
            for monthOffset in 0..<12 {
                guard let monthDate = calendar.date(byAdding: .month, value: -monthOffset, to: end) else { continue }
                guard let monthInterval = calendar.dateInterval(of: .month, for: monthDate) else { continue }

                let bucketTx = transactions.filter { $0.date >= monthInterval.start && $0.date < monthInterval.end }
                let income = bucketTx.filter { $0.type == .income }.reduce(0) { $0 + $1.amount }
                let expense = bucketTx.filter { $0.type == .expense }.reduce(0) { $0 + $1.amount }

                let label = LocalizedDate.monthName(Calendar.current.component(.month, from: monthDate) , short: true)

                buckets.append(ChartBucket(
                    label: label,
                    income: income,
                    expense: expense,
                    profit: income - expense,
                    startDate: monthInterval.start
                ))
            }
        }

        return buckets.reversed()
    }
}

// MARK: - Data Models

enum TimePeriod: CaseIterable {
    case sevenDays
    case thirtyDays
    case threeMonths
    case oneYear

    var displayName: String {
        switch self {
        case .sevenDays: return L("reports.period.7d")
        case .thirtyDays: return L("reports.period.30d")
        case .threeMonths: return L("reports.period.3m")
        case .oneYear: return L("reports.period.1y")
        }
    }
}

enum ChartType {
    case income
    case expense
    case profit

    var displayName: String {
        switch self {
        case .income: return L("finance.income")
        case .expense: return L("finance.expense")
        case .profit: return L("finance.profit")
        }
    }
}

struct PeriodData {
    let periodStart: Date
    let periodEnd: Date
    let income: Double
    let expense: Double
    let profit: Double
    let categoryBreakdown: [CategoryBreakdown]
    let chartBuckets: [ChartBucket]
    let dailyBreakdown: [DailyBreakdown]
    let categoryProfitBreakdown: [CategoryProfit]
    let allTransactions: [Transaction]
}

struct ChartBucket: Identifiable {
    let id = UUID()
    let label: String
    let income: Double
    let expense: Double
    let profit: Double
    let startDate: Date
}

struct DailyBreakdown: Identifiable {
    let id = UUID()
    let date: Date
    let income: Double
    let expense: Double
    let profit: Double
    let transactions: [Transaction]

    var hasTransactions: Bool {
        !transactions.isEmpty
    }
}

// MARK: - Bar Chart Component

struct DetailedBarChartView: View {
    let buckets: [ChartBucket]
    let chartType: ChartType
    let currency: Currency
    let period: TimePeriod

    var body: some View {
        GeometryReader { geometry in
            let maxValue = getMaxValue()
            let barWidth: CGFloat = min(20, (geometry.size.width - CGFloat(buckets.count - 1) * 8) / CGFloat(buckets.count))

            HStack(alignment: .bottom, spacing: 8) {
                ForEach(buckets) { bucket in
                    let value = getValue(for: bucket)
                    let absValue = abs(value)
                    let barHeight = maxValue > 0 ? (absValue / maxValue) * 120 : 0

                    VStack(spacing: 4) {
                        // Value label above bar
                        Text(formatCompactValue(absValue))
                            .font(.system(size: 9, weight: .medium))
                            .foregroundColor(Theme.secondaryText)
                            .frame(height: 12)

                        // Bar
                        VStack(spacing: 0) {
                            Spacer()
                            RoundedRectangle(cornerRadius: 3)
                                .fill(getColor(for: value))
                                .frame(width: barWidth, height: max(2, barHeight))
                        }
                        .frame(height: 120)

                        // Bucket label below bar
                        Text(bucket.label)
                            .font(.system(size: 9))
                            .foregroundColor(Theme.secondaryText)
                            .lineLimit(1)
                            .frame(height: 14)
                    }
                }
            }
            .frame(maxWidth: .infinity)
        }
    }

    private func getValue(for bucket: ChartBucket) -> Double {
        switch chartType {
        case .income: return bucket.income
        case .expense: return bucket.expense
        case .profit: return bucket.profit
        }
    }

    private func getMaxValue() -> Double {
        let values = buckets.map { abs(getValue(for: $0)) }
        return values.max() ?? 1
    }

    private func getColor(for value: Double) -> Color {
        switch chartType {
        case .income: return Color(red: 0.18, green: 0.62, blue: 0.27)
        case .expense: return Color(red: 0.85, green: 0.23, blue: 0.23)
        case .profit: return value >= 0 ? Color(red: 0.19, green: 0.44, blue: 0.84) : Color(red: 0.85, green: 0.23, blue: 0.23)
        }
    }

    private func formatCompactValue(_ value: Double) -> String {
        if value >= 1_000_000 {
            return String(format: "%.1fM", value / 1_000_000)
        } else if value >= 1_000 {
            return String(format: "%.0fK", value / 1_000)
        } else if value > 0 {
            return String(format: "%.0f", value)
        } else {
            return ""
        }
    }
}

// MARK: - Preview

struct DetailedReportView_Previews: PreviewProvider {
    static var previews: some View {
        let env = AppEnvironment(persistence: .preview)
        DetailedReportView(repository: env.transactionRepository)
            .environmentObject(AppSettings.shared)
            .environmentObject(FinanceCoordinator())
    }
}
