import SwiftUI

struct MainTabView: View {


    @EnvironmentObject var environment: AppEnvironment

    // FinanceCoordinator is created here (root owner) and injected
    // into the entire view hierarchy via .environmentObject(financeCoordinator).
    // Any view can then trigger Finance tab navigation by mutating
    // financeCoordinator.selectedTransactionID.
    // The coordinator's selectedTab property is also bound to the TabView
    // so that Finance's back button can navigate to Dashboard.
    @StateObject private var financeCoordinator = FinanceCoordinator()
    @Namespace private var pillNamespace
    private let selectedTabGreen = Color(red: 0.11, green: 0.37, blue: 0.13) // #1B5E20 (same as income total)

    var body: some View {
        ZStack {
            // Content area using TabView (with hidden native tab bar)
            TabView(selection: $financeCoordinator.selectedTab) {
                DashboardView(environment: environment, selectedTab: $financeCoordinator.selectedTab)
                    .tag(0)

                FinanceTabView(repository: environment.transactionRepository)
                    .tag(1)

                ReportsView(repository: environment.transactionRepository)
                    .tag(2)

                SettingsView(environment: environment)
                    .tag(3)
            }
            .onAppear {
                // Hide the native tab bar
                UITabBar.appearance().isHidden = true
            }

            // Custom colorful tab bar at bottom
            VStack {
                Spacer()
                customTabBar
            }
            .ignoresSafeArea(.keyboard)
        }
        .environmentObject(financeCoordinator)
        .environmentObject(environment.monthSelection)
    }

    private var customTabBar: some View {
        HStack(spacing: 0) {
            tabBarButton(icon: "house.fill", label: L("tab.dashboard"), index: 0)
            tabBarButton(icon: "bag.fill", label: L("tab.finance"), index: 1)
            tabBarButton(icon: "chart.bar.fill", label: L("tab.reports"), index: 2)
            tabBarButton(icon: "gearshape.fill", label: L("tab.settings"), index: 3)
        }
        .padding(.horizontal, 8)
        .padding(.top, 4)
        .padding(.bottom, 4)
        .animation(.spring(response: 0.35, dampingFraction: 0.8), value: financeCoordinator.selectedTab)
        .background(
            Color(.systemBackground)
                .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: -2)
                .ignoresSafeArea(edges: .bottom)
        )
    }

    private func tabBarButton(icon: String, label: String, index: Int) -> some View {
        let isSelected = financeCoordinator.selectedTab == index
        return Button {
            financeCoordinator.selectedTab = index
        } label: {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 22))

                Text(label)
                    .font(.system(size: 10, weight: isSelected ? .semibold : .regular))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
            .foregroundColor(isSelected ? .white : Theme.secondaryText)
            .padding(.vertical, 6)
            .padding(.horizontal, 6)
            .frame(maxWidth: .infinity)
            .background(
                ZStack {
                    if isSelected {
                        Capsule()
                            .fill(selectedTabGreen)
                            .matchedGeometryEffect(id: "selectedTabPill", in: pillNamespace)
                    }
                }
            )
            .padding(.horizontal, 4)
            .contentShape(Rectangle())
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct MainTabView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabView()
            .environmentObject(AppEnvironment(persistence: .preview))
    }
}
