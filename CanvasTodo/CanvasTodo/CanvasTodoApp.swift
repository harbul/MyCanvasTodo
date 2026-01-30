import SwiftUI

@main
struct CanvasTodoApp: App {
    @StateObject private var authStore = AuthStore()
    
    var body: some Scene {
        WindowGroup {
            if authStore.isAuthenticated {
                ContentView()
                    .environmentObject(authStore)
            } else {
                OnboardingView()
                    .environmentObject(authStore)
            }
        }
    }
}

