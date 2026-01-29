import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var authStore: AuthStore
    @StateObject private var viewModel = OnboardingViewModel()
    
    @State private var baseURL: String = ""
    @State private var token: String = ""
    @State private var showingValidation = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Canvas Base URL", text: $baseURL, prompt: Text("https://sjsu.instructure.com"))
                        .autocapitalization(.none)
                        .autocorrectionDisabled()
                        .keyboardType(.URL)
                    
                    SecureField("Personal Access Token", text: $token, prompt: Text("Paste your Canvas PAT"))
                        .autocapitalization(.none)
                        .autocorrectionDisabled()
                } header: {
                    Text("Canvas Credentials")
                } footer: {
                    Text("Get your Personal Access Token from Canvas: Account → Settings → Approved Integrations → New Access Token")
                }
                
                Section {
                    Button(action: validateAndSave) {
                        HStack {
                            if viewModel.isValidating {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            }
                            Text(viewModel.isValidating ? "Validating..." : "Validate & Save")
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .disabled(baseURL.isEmpty || token.isEmpty || viewModel.isValidating)
                    .buttonStyle(.borderedProminent)
                }
                
                if let error = viewModel.error {
                    Section {
                        HStack {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.orange)
                            Text(error)
                                .font(.caption)
                        }
                    }
                }
            }
            .navigationTitle("Canvas Todo Setup")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    private func validateAndSave() {
        Task {
            await viewModel.validateAndSave(baseURL: baseURL, token: token, authStore: authStore)
        }
    }
}

@MainActor
class OnboardingViewModel: ObservableObject {
    @Published var isValidating = false
    @Published var error: String?
    
    func validateAndSave(baseURL: String, token: String, authStore: AuthStore) async {
        isValidating = true
        error = nil
        
        defer {
            isValidating = false
        }
        
        do {
            // Validate URL format
            guard baseURL.contains(".") else {
                error = "Please enter a valid Canvas URL (e.g., sjsu.instructure.com)"
                return
            }
            
            // Create API client and validate token
            let client = CanvasAPIClient(baseURL: baseURL, token: token)
            let user = try await client.validateToken()
            
            // Save credentials
            try authStore.saveCredentials(baseURL: baseURL, token: token)
            
            // Success - app will navigate to main view
            print("✅ Authenticated as: \(user.name)")
            
        } catch let error as CanvasAPIError {
            switch error {
            case .tokenExpired:
                self.error = "Token expired or invalid. Please generate a new Personal Access Token in Canvas."
            case .invalidURL:
                self.error = "Invalid Canvas URL format"
            case .httpError(let code):
                self.error = "Canvas API error (\(code)). Check your URL and try again."
            default:
                self.error = error.localizedDescription
            }
        } catch {
            self.error = "Failed to validate: \(error.localizedDescription)"
        }
    }
}

#Preview {
    OnboardingView()
}
