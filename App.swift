import SwiftUI

@main
struct PS5InspiredLauncherApp: App {
    @StateObject private var library = GameLibraryStore()
    @StateObject private var settings = SettingsStore()

    var body: some Scene {
        WindowGroup {
            DashboardView()
                .environmentObject(library)
                .environmentObject(settings)
                .preferredColorScheme(.dark)
        }
    }
}
