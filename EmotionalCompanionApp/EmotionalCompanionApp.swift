import SwiftUI

@main
struct EmotionalCompanionApp: App {
    @StateObject private var appState = AppState()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
                .onAppear {
                    NotificationManager.shared.requestAuthorization()
                }
        }
    }
}
