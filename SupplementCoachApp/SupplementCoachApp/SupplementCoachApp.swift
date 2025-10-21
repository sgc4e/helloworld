import SwiftUI

@main
struct SupplementCoachApp: App {
    @StateObject private var dataManager = DataManager()

    var body: some Scene {
        WindowGroup {
            if dataManager.hasCompletedOnboarding {
                MainTabView()
                    .environmentObject(dataManager)
            } else {
                OnboardingView()
                    .environmentObject(dataManager)
            }
        }
    }
}
