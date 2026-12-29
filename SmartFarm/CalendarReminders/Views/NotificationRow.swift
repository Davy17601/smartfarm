import SwiftUI

/// One row in the Notifications tab: a round checkbox (or, in "បានធ្វើរួច", a
/// filled checkmark that undoes completion), a category icon in a colored
/// rounded square, title + date/time, and a trailing status pill. Swipeable
/// left to reveal "ធ្វើរួច"/"លុប" (not shown in "បានធ្វើរួច", where the
/// checkmark itself is the undo control). Tapping the row body (not the
/// checkbox) opens the item in the existing add/edit sheet.
struct NotificationRow: View {
    let item: AgendaItem
    let segment: NotificationsSegment
    /// Upcoming/overdue only: true for the ~0.8s window after the checkbox is
    /// tapped, during which `NotificationsView` has already saved the
    /// completion but is deliberately holding the row in this segment so the
    /// checkmark is visible before it animates away. Forces the "checked"
    /// look even though `segment` hasn't changed, and disables the checkbox
    /// so a second tap in that window can't re-toggle or double-fire.
    var isPendingComplete: Bool = false
    let onToggle: () -> Void
    let onTap: () -> Void
    let onDelete: () -> Void

    @State private var confirmingDelete = false

    /// Whether the checkbox should render as the filled green checkmark.
    private var showsChecked: Bool { segment == .completed || isPendingComplete }

    var body: some View {
        SwipeActionsRow(actions: swipeActions) {
            // `checkbox` is a sibling of the row's tap `Button`, not nested
            // inside its label — SwiftUI doesn't reliably route taps to a
            // Button nested inside another Button's label, so nesting it
            // here would make the checkbox untappable (or fire the wrong
            // action, opening the editor instead of toggling done).
            HStack(spacing: 12) {
                checkbox
                Button(action: onTap) {
                    HStack(spacing: 12) {
                        iconBadge
                        titleBlock
                        Spacer(minLength: 8)
                        trailingBadge
                    }
                }
                .buttonStyle(PlainButtonStyle())
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 15)
            .background(Color.white)
            .opacity(isPendingComplete ? 0.7 : 1)
        }
        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 3)
        .alert(isPresented: $confirmingDelete) {
            Alert(title: Text(L("notif.delete.confirmTitle")),
                  message: Text(L("notif.delete.confirmMessage")),
                  primaryButton: .destructive(Text(L("common.delete")), action: onDelete),
                  secondaryButton: .cancel(Text(L("common.cancel"))))
        }
    }

    // MARK: - Checkbox / checkmark

    private var checkbox: some View {
        Button(action: handleToggle) {
            ZStack {
                Circle()
                    .fill(showsChecked ? CalendarTheme.farmGreen : Color.clear)
                Circle()
                    .stroke(showsChecked ? Color.clear : CalendarTheme.mutedText.opacity(0.35), lineWidth: 2)
                if showsChecked {
                    Image(systemName: "checkmark")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                        .transition(.scale.combined(with: .opacity))
                }
            }
            .frame(width: 28, height: 28)
            // No `value:`-based `.animation()` (iOS 15+, see AppWelcomeView.swift)
            // — the parameterless form still animates the checkmark
            // scaling/fading in whenever this view re-renders inside a
            // `withAnimation` (the spring `NotificationsView.toggle()` wraps
            // the pending-complete flag in).
            .animation(.spring(response: 0.3, dampingFraction: 0.55))
            // Visible circle stays a fixed size (same row spacing) but the
            // tappable area is widened to the 44x44pt minimum by hit-testing a
            // larger rect than the view's own layout frame.
            .contentShape(Rectangle().inset(by: -8))
        }
        .buttonStyle(PlainButtonStyle())
        // Blocks a second tap during the pending window — `onToggle` would
        // otherwise be invoked again before the delayed removal/reload,
        // re-marking or racing the same item.
        .disabled(isPendingComplete)
    }

    private func handleToggle() {
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        onToggle()
    }

    // MARK: - Icon badge

    private var iconBadge: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(item.accentColor.opacity(0.15))
                .frame(width: 40, height: 40)
            Image(systemName: item.icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(item.accentColor)
        }
    }

    // MARK: - Title / subtitle

    private var titleBlock: some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(item.title)
                .font(.system(size: 17, weight: .bold, design: .rounded))
                .foregroundColor(showsChecked ? CalendarTheme.mutedText : Theme.primaryText)
                .strikethrough(showsChecked)
                .lineLimit(1)
                .minimumScaleFactor(0.9)
            Text(subtitleText)
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundColor(CalendarTheme.mutedText)
                .lineLimit(1)
                .minimumScaleFactor(0.9)
        }
    }

    private var subtitleText: String {
        if segment == .completed, let completedAt = item.completedAt {
            return String(format: L("notif.completedOn"), LocalizedDate.dayMonthString(completedAt))
        }
        return item.subtitle
    }

    // MARK: - Trailing status pill

    @ViewBuilder
    private var trailingBadge: some View {
        switch segment {
        case .upcoming:  pill(text: upcomingPillText, color: CalendarTheme.farmGreen)
        case .overdue:   pill(text: overduePillText, color: Theme.expense)
        case .completed: EmptyView()
        }
    }

    private func pill(text: String, color: Color) -> some View {
        Text(text)
            .font(.system(size: 12, weight: .bold, design: .rounded))
            .foregroundColor(.white)
            .lineLimit(1)
            .minimumScaleFactor(0.8)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(color)
            .clipShape(Capsule())
            .fixedSize()
    }

    private var upcomingPillText: String {
        switch daysBetween(Date(), item.date) {
        case 0:  return L("home.pill.today")
        case 1:  return L("home.pill.tomorrow")
        case let days: return String(format: L("home.pill.daysLeft"), LocalizedDate.localizedNumber(days))
        }
    }

    private var overduePillText: String {
        let daysOverdue = daysBetween(item.date, Date())
        if daysOverdue <= 0 {
            return L("notif.pill.overdueToday")
        }
        return String(format: L("notif.pill.overdueDays"), LocalizedDate.localizedNumber(daysOverdue))
    }

    /// Whole calendar days from `from` to `to`, clamped to >= 0.
    private func daysBetween(_ from: Date, _ to: Date) -> Int {
        let calendar = Calendar.current
        let start = calendar.startOfDay(for: from)
        let end = calendar.startOfDay(for: to)
        return max(calendar.dateComponents([.day], from: start, to: end).day ?? 0, 0)
    }

    // MARK: - Swipe actions

    private var swipeActions: [SwipeAction] {
        guard segment != .completed, !isPendingComplete else { return [] }
        return [
            SwipeAction(title: L("notif.swipe.done"), icon: "checkmark", color: CalendarTheme.farmGreen, action: handleToggle),
            SwipeAction(title: L("common.delete"), icon: "trash", color: Theme.expense) {
                confirmingDelete = true
            }
        ]
    }
}

struct NotificationRow_Previews: PreviewProvider {
    static var previews: some View {
        let activity = FarmActivity(title: "ស្រោចទឹក", date: Date(), category: .watering)
        var completedActivity = activity
        completedActivity.isCompleted = true
        completedActivity.completedAt = Date()

        return VStack(spacing: 12) {
            NotificationRow(item: .activity(activity), segment: .upcoming, onToggle: {}, onTap: {}, onDelete: {})
            NotificationRow(item: .activity(activity), segment: .overdue, onToggle: {}, onTap: {}, onDelete: {})
            NotificationRow(item: .activity(completedActivity), segment: .completed, onToggle: {}, onTap: {}, onDelete: {})
        }
        .padding()
        .background(Color(red: 0xF3 / 255, green: 0xF8 / 255, blue: 0xF1 / 255))
        .previewLayout(.sizeThatFits)
    }
}
