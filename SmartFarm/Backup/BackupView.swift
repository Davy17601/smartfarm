import SwiftUI
import UniformTypeIdentifiers

/// Backup & Restore screen: export all data to a JSON file (share sheet) and
/// restore from a picked JSON file. Pushed from the Settings tab.
struct BackupView: View {
    let environment: AppEnvironment

    @State private var shareItems: [Any] = []
    @State private var showingShare = false
    @State private var showingPicker = false
    @State private var message: String?

    private var service: BackupService { environment.makeBackupService() }

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.Spacing.m) {
                FarmCard {
                    Text(L("backup.description"))
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Theme.secondaryText)
                        .lineLimit(3)
                        .minimumScaleFactor(0.85)
                }

                boldActionButton(title: L("backup.export"), systemImage: "square.and.arrow.up") {
                    exportBackup()
                }
                boldActionButton(title: L("backup.restore"), systemImage: "square.and.arrow.down") {
                    showingPicker = true
                }

                if let message = message {
                    Text(message)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Theme.secondaryText)
                        .lineLimit(2)
                        .minimumScaleFactor(0.85)
                }
            }
            .padding(Theme.Spacing.m)
        }
        .background(Theme.background.ignoresSafeArea())
        .navigationTitle(L("settings.backup"))
        .sheet(isPresented: $showingShare) { ActivityShareSheet(items: shareItems) }
        .sheet(isPresented: $showingPicker) {
            DocumentPicker(contentTypes: [.json]) { url in
                let ok = service.restore(from: url)
                message = ok ? L("backup.restoreSuccess") : L("backup.restoreFailed")
            }
        }
    }

    /// Same visual recipe as the shared `PrimaryButton` (full-width,
    /// `Theme.brand` fill, `ScaleButtonStyle`) but with an explicit bolder/
    /// larger label — kept local to this screen rather than changing
    /// `PrimaryButton` itself, since that component is also used outside the
    /// Settings/Backup/Reports screens this font pass is scoped to.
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

    private func exportBackup() {
        guard let url = service.exportFile() else {
            message = L("backup.exportFailed")
            return
        }
        shareItems = [url]
        showingShare = true
    }
}
