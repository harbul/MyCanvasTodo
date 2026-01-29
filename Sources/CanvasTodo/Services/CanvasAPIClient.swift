import Foundation

/// Client for Canvas LMS API calls using Personal Access Token
actor CanvasAPIClient {
    private let baseURL: String
    private let token: String
    private let session: URLSession
    
    init(baseURL: String, token: String) {
        self.baseURL = baseURL.trimmingCharacters(in: .whitespacesAndNewlines)
            .trimmingCharacters(in: CharacterSet(charactersIn: "/"))
        self.token = token
        self.session = URLSession.shared
    }
    
    // MARK: - Token Validation
    
    /// Validates the token by fetching current user profile
    func validateToken() async throws -> CanvasUser {
        let endpoint = "/api/v1/users/self/profile"
        let url = try buildURL(endpoint: endpoint)
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await session.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw CanvasAPIError.invalidResponse
        }
        
        // Handle token expiration/invalid
        if httpResponse.statusCode == 401 {
            throw CanvasAPIError.tokenExpired
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw CanvasAPIError.httpError(statusCode: httpResponse.statusCode)
        }
        
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(CanvasUser.self, from: data)
    }
    
    // MARK: - Helpers
    
    private func buildURL(endpoint: String) throws -> URL {
        let fullURLString = "https://\(baseURL)\(endpoint)"
        guard let url = URL(string: fullURLString) else {
            throw CanvasAPIError.invalidURL
        }
        return url
    }
}

// MARK: - Models

struct CanvasUser: Codable {
    let id: Int
    let name: String
    let primaryEmail: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case primaryEmail = "primary_email"
    }
}

enum CanvasAPIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case tokenExpired
    case httpError(statusCode: Int)
    case decodingError(Error)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid Canvas URL"
        case .invalidResponse:
            return "Invalid response from Canvas"
        case .tokenExpired:
            return "Token expired or invalid. Please generate a new Personal Access Token in Canvas."
        case .httpError(let code):
            return "HTTP error: \(code)"
        case .decodingError(let error):
            return "Failed to parse response: \(error.localizedDescription)"
        }
    }
}
