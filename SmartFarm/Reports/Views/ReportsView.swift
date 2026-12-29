import SwiftUI

/// Reports screen: monthly farm-activity chart, completed/upcoming summary,
/// and CSV / PDF export. Pushed from the Settings tab.
struct ReportsView: View {
    @StateObject private var viewModel: ReportsViewModel
    @State private var shareItems: [Any] = []
    @State private var showingShare = false

    init(activityRepository: FarmActivityRepositoryProtocol,
         reminderRepository: ReminderRepositoryProtocol) {
        _viewModel = StateObject(wrappedValue: ReportsViewModel(
            activityRepository: activityRepository,
            reminderRepository: reminderRepository
        ))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.Spacing.m) {
                FarmCard {
                    reportsSectionTitle(L("reports.last6"))
                    MonthlyActivityBarChartView(counts: viewModel.monthlyActivityCounts)
                        .frame(height: 220)
                }

                FarmCard {
                    reportsSectionTitle(L("reports.byCategory"))
                    categoryBreakdown
                }

                FarmCard {
                    reportsSectionTitle(L("reports.summary"))
                    HStack(spacing: Theme.Spacing.s) {
                        SummaryCardView(title: L("reports.completedActivities"),
                                        value: "\(viewModel.completedActivitiesCount)",
                                        systemImage: "checkmark.circle.fill", tint: Theme.income)
                        SummaryCardView(title: L("reports.upcomingActivities"),
                                        value: "\(viewModel.upcomingActivitiesCount)",
                                        systemImage: "calendar", tint: Theme.brand)
                    }
                    HStack(spacing: Theme.Spacing.s) {
                        SummaryCardView(title: L("reports.completedReminders"),
                                        value: "\(viewModel.completedRemindersCount)",
                                        systemImage: "checkmark.circle.fill", tint: Theme.income)
                        SummaryCardView(title: L("reports.upcomingReminders"),
                                        value: "\(viewModel.upcomingRemindersCount)",
                                        systemImage: "bell.fill", tint: Theme.brand)
                    }
                }

                boldActionButton(title: L("reports.exportCSV"), systemImage: "tablecells") { exportCSV() }
                boldActionButton(title: L("reports.exportPDF"), systemImage: "doc.richtext") { exportPDF() }
            }
            .padding(Theme.Spacing.m)
        }
        .background(Theme.background.ignoresSafeArea())
        .navigationTitle(L("reports.title"))
        .onAppear { viewModel.reload() }
        .sheet(isPresented: $showingShare) { ActivityShareSheet(items: shareItems) }
    }

    /// Larger/bolder than the shared `SectionHeader` component (which this
    /// screen used to use) — kept local since that component is also used
    /// outside the Settings/Backup/Reports screens this font pass is scoped to.
    private func reportsSectionTitle(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 18, weight: .bold))
            .foregroundColor(Theme.primaryText)
            .lineLimit(1)
            .minimumScaleFactor(0.85)
    }

    /// Same visual recipe as the shared `PrimaryButton` (full-width,
    /// `Theme.brand` fill, `ScaleButtonStyle`) but with an explicit bolder/
    /// larger label — kept local rather than changing `PrimaryButton` itself,
    /// since that component is also used outside the screens this pass covers.
    private func boldActionButton(title: String, systemImage: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: Theme.Spacing.s) {
                Image(systemName: systemImage)
                    .font(.system(size: 17, weight: .bold))
                Text(title)
                    .font(.system(size: 17, weight: .bold))
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, Theme.Spacing.m)
            .background(Theme.brand)
            .foregroundColor(.white)
            .cornerRadius(Theme.Radius.button)
        }
        .buttonStyle(ScaleButtonStyle())
    }

    private var categoryBreakdown: some View {
        VStack(spacing: Theme.Spacing.s) {
            ForEach(viewModel.activityCategoryCounts, id: \.category) { entry in
                HStack(spacing: Theme.Spacing.s) {
                    Image(systemName: entry.category.systemImage)
                        .foregroundColor(entry.category.color)
                        .frame(width: 22)
                    Text(entry.category.displayName)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Theme.primaryText)
                        .lineLimit(1)
                        .minimumScaleFactor(0.85)
                    Spacer()
                    Text("\(entry.count)")
                        .font(.system(size: 16, weight: .bold).monospacedDigit())
                        .foregroundColor(Theme.secondaryText)
                }
            }
        }
    }

    private func exportCSV() {
        guard let url = ReportExporter.csvFile(activities: viewModel.activities,
                                               reminders: viewModel.reminders) else { return }
        present([url])
    }

    private func exportPDF() {
        guard let url = ReportExporter.pdfFile(
            activities: viewModel.activities,
            reminders: viewModel.reminders,
            monthlyActivityCounts: viewModel.monthlyActivityCounts
        ) else { return }
        present([url])
    }

    private func present(_ items: [Any]) {
        shareItems = items
        showingShare = true
    }
}
