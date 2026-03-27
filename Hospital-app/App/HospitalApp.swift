import SwiftUI
import SwiftData

@main
struct HospitalApp: App {

    @StateObject private var dataService = HospitalDataService()
    @StateObject private var authService = AuthService()

    var body: some Scene {
        WindowGroup {
            ContentRoot()
                .environmentObject(dataService)
                .environmentObject(authService)
                .tint(Theme.green)
                .task {
                    await NotificationService.shared.requestPermission()
                }
        }
        .modelContainer(ModelContainer.hospital)
    }
}

// MARK: - Content Root

private struct ContentRoot: View {
    @EnvironmentObject private var authService: AuthService

    var body: some View {
        if authService.isAuthenticated {
            MainTabView()
        } else {
            LoginView(authService: authService)
        }
    }
}
