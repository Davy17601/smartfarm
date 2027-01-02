import SwiftUI

/// One agenda row — a scheduled activity or reminder shown as a tappable
/// card with a leading icon badge, title/subtitle, a Today/Later status
/// pill, and a trailing chevron. Shared by the Calendar tab's schedule
/// section, "Today's tasks", and "View full schedule" screens so they all
/// look and behave the same; tapping opens the item for editing, and a
/// context menu (long-press) offers delete.
struct AgendaRow: View {
    let item: AgendaItem
    let onTap: () -> Void
    let onDelete: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                ZStack {
                    Circle().fill(item.accentColor.opacity(0.15)).frame(width: 40, height: 40)
                    Image(systemName: item.icon)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(item.accentColor)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(item.title)
                        .font(.system(size: 17, weight: .bold))
                        .foregroundColor(Theme.primaryText)
                        .lineLimit(1)
                        .minimumScaleFactor(0.85)
                        .layoutPriority(0)
                    Text(item.subtitle)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(CalendarTheme.mutedText)
                        .lineLimit(1)
                        .fixedSize(horizontal: true, vertical: false)
                        .minimumScaleFactor(0.85)
                        .layoutPriority(1)
                }

                Spacer()

                statusPill
                    .layoutPriority(1)

                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(Theme.secondaryText.opacity(0.4))
            }
            .padding(Theme.Spacing.m)
            .farmCard()
        }
        .buttonStyle(ScaleButtonStyle())
        .contextMenu {
            Button(action: onDelete) {
                Label(L("common.delete"), systemImage: "trash")
            }
        }
    }

    private var statusPill: some View {
        let isToday = Calendar.current.isDateInToday(item.date)
        return Text(isToday ? L("calendar.pill.today") : L("calendar.pill.later"))
            .font(.system(size: 11, weight: .bold))
            .foregroundColor(.white)
            .lineLimit(1)
            .fixedSize(horizontal: true, vertical: false)
            .minimumScaleFactor(0.85)
            .padding(.horizontal, 9)
            .padding(.vertical, 5)
            .background(isToday ? CalendarTheme.farmGreen : CalendarTheme.actionBlue)
            .clipShape(Capsule())
    }
}
