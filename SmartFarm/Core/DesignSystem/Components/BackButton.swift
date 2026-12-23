import SwiftUI

/// Consistent top-left back affordance for custom (non-system-nav-bar)
/// headers over a colored background — a white, semibold `chevron.left` in a
/// subtle translucent circle, with a 44x44pt tap target. Used by both the
/// Calendar tab header (`CalendarTabView`) and the Notifications tab header
/// (`NotificationsView`) so the two read identically.
struct BackButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.2))
                    .frame(width: 44, height: 44)
                Image(systemName: "chevron.left")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
            }
        }
        .buttonStyle(ScaleButtonStyle())
    }
}

struct BackButton_Previews: PreviewProvider {
    static var previews: some View {
        BackButton(action: {})
            .previewLayout(.sizeThatFits)
            .padding()
            .background(Color.green)
    }
}
