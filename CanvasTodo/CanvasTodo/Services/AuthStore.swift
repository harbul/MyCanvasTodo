import Foundation
import Security

/// Manages Canvas authentication credentials stored securely in Keychain
@MainActor
class AuthStore: ObservableObject {
    @Published var baseURL: String?
    @Published var personalAccessToken: String?
    @Published var isAuthenticated: Bool = false
    
    private let baseURLKey = "com.canvastodo.baseURL"
    private let tokenKey = "com.canvastodo.personalAccessToken"
    
    init() {
        loadCredentials()
    }
    
    // MARK: - Keychain Operations
    
    func saveCredentials(baseURL: String, token: String) throws {
        // Save base URL to UserDefaults (not sensitive)
        UserDefaults.standard.set(baseURL, forKey: baseURLKey)
        
        // Save token to Keychain (sensitive)
        try saveToKeychain(key: tokenKey, value: token)
        
        self.baseURL = baseURL
        self.personalAccessToken = token
        self.isAuthenticated = true
    }
    
    func clearCredentials() {
        UserDefaults.standard.removeObject(forKey: baseURLKey)
        deleteFromKeychain(key: tokenKey)
        
        self.baseURL = nil
        self.personalAccessToken = nil
        self.isAuthenticated = false
    }
    
    private func loadCredentials() {
        self.baseURL = UserDefaults.standard.string(forKey: baseURLKey)
        self.personalAccessToken = loadFromKeychain(key: tokenKey)
        self.isAuthenticated = baseURL != nil && personalAccessToken != nil
    }
    
    // MARK: - Keychain Helpers
    
    private func saveToKeychain(key: String, value: String) throws {
        let data = value.data(using: .utf8)!
        
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecValueData as String: data
        ]
        
        // Delete existing item first
        SecItemDelete(query as CFDictionary)
        
        // Add new item
        let status = SecItemAdd(query as CFDictionary, nil)
        guard status == errSecSuccess else {
            throw AuthError.keychainSaveFailed
        }
    }
    
    private func loadFromKeychain(key: String) -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true
        ]
        
        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        
        guard status == errSecSuccess,
              let data = result as? Data,
              let value = String(data: data, encoding: .utf8) else {
            return nil
        }
        
        return value
    }
    
    private func deleteFromKeychain(key: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key
        ]
        
        SecItemDelete(query as CFDictionary)
    }
}

enum AuthError: LocalizedError {
    case keychainSaveFailed
    case invalidCredentials
    case tokenExpired
    
    var errorDescription: String? {
        switch self {
        case .keychainSaveFailed:
            return "Failed to save credentials securely"
        case .invalidCredentials:
            return "Invalid Canvas URL or token"
        case .tokenExpired:
            return "Token expired. Please generate a new Personal Access Token in Canvas."
        }
    }
}
