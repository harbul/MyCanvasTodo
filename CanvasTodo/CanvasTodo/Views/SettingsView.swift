import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var authStore: AuthStore
    @State private var showingTokenExpiredAlert = false
    
    var body: some View {
        NavigationStack {
            Form {
                if authStore.isAuthenticated {
                    Section {
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                            Text("Authenticated")
                        }
                        
                        if let baseURL = authStore.baseURL {
                            LabeledContent("Canvas URL") {
                                Text(baseURL)
                                    .foregroundColor(.secondary)
                            }
                        }
                    } header: {
                        Text("Status")
                    }
                    
                    Section {
                        Button(role: .destructive, action: {
                            authStore.clearCredentials()
                        }) {
                            HStack {
                                Image(systemName: "trash")
                                Text("Clear Credentials")
                            }
                        }
                    }
                } else {
                    Section {
                        NavigationLink("Set Up Canvas Credentials") {
                            OnboardingView()
                                .environmentObject(authStore)
                        }
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
}
