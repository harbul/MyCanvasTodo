import SwiftUI

struct ContentView: View {
    @EnvironmentObject var authStore: AuthStore
    
    var body: some View {
        TabView {
            DueSoonView()
                .tabItem {
                    Label("Due Soon", systemImage: "clock.fill")
                }
            
            UpcomingView()
                .tabItem {
                    Label("Upcoming", systemImage: "calendar")
                }
            
            UpdatedView()
                .tabItem {
                    Label("Updated", systemImage: "bell.badge")
                }
            
            PastView()
                .tabItem {
                    Label("Past", systemImage: "checkmark.circle")
                }
            
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
        }
    }
}

// Placeholder views for tabs (will be implemented in later milestones)
struct DueSoonView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Due Soon",
                systemImage: "clock.fill",
                description: Text("Assignments due within 24 hours will appear here.")
            )
            .navigationTitle("Due Soon")
        }
    }
}

struct UpcomingView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Upcoming",
                systemImage: "calendar",
                description: Text("All upcoming assignments will appear here.")
            )
            .navigationTitle("Upcoming")
        }
    }
}

struct UpdatedView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Updated",
                systemImage: "bell.badge",
                description: Text("Recently changed assignments will appear here.")
            )
            .navigationTitle("Updated")
        }
    }
}

struct PastView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Past / Completed",
                systemImage: "checkmark.circle",
                description: Text("Completed and past due assignments will appear here.")
            )
            .navigationTitle("Past")
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AuthStore())
}

