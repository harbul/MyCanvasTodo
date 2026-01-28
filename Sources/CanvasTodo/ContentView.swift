import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Canvas Todo",
                systemImage: "checklist",
                description: Text("Project scaffold is ready. Next: iOS app targets, Canvas PAT setup, and sync.")
            )
            .navigationTitle("Canvas Todo")
        }
    }
}

#Preview {
    ContentView()
}

