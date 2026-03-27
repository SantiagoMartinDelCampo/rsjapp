import Foundation

// MARK: - Auth Models

struct AuthUser: Codable, Identifiable, Equatable {
    let id: String
    let nombre: String
    let email: String
}

// MARK: - AuthService

@MainActor
final class AuthService: ObservableObject {

    @Published private(set) var currentUser: AuthUser?
    @Published private(set) var isAuthenticated = false

    private let tokenKey = "com.realsanjose.hospital-app.authToken"
    private let userKey = "com.realsanjose.hospital-app.authUser"

    init() {
        restoreSession()
    }

    // MARK: - Public

    func login(email: String, password: String) async throws {
        try await Task.sleep(for: .milliseconds(600))

        guard !email.isEmpty, !password.isEmpty else {
            throw AuthError.invalidCredentials
        }

        let user = AuthUser(id: UUID().uuidString, nombre: "Paciente", email: email)
        let token = "demo-\(UUID().uuidString)"

        saveToken(token)
        saveUser(user)
        currentUser = user
        isAuthenticated = true
    }

    func register(nombre: String, email: String, password: String) async throws {
        try await Task.sleep(for: .milliseconds(600))

        guard !nombre.isEmpty, !email.isEmpty, password.count >= 6 else {
            throw AuthError.invalidCredentials
        }

        let user = AuthUser(id: UUID().uuidString, nombre: nombre, email: email)
        let token = "demo-\(UUID().uuidString)"

        saveToken(token)
        saveUser(user)
        currentUser = user
        isAuthenticated = true
    }

    func logout() {
        KeychainService.shared.delete(key: tokenKey)
        KeychainService.shared.delete(key: userKey)
        currentUser = nil
        isAuthenticated = false
    }

    // MARK: - Private

    private func restoreSession() {
        guard let user = loadUser(),
              KeychainService.shared.read(key: tokenKey) != nil else { return }
        currentUser = user
        isAuthenticated = true
    }

    private func saveToken(_ token: String) {
        if let data = token.data(using: .utf8) {
            KeychainService.shared.save(key: tokenKey, data: data)
        }
    }

    private func saveUser(_ user: AuthUser) {
        if let data = try? JSONEncoder().encode(user) {
            KeychainService.shared.save(key: userKey, data: data)
        }
    }

    private func loadUser() -> AuthUser? {
        guard let data = KeychainService.shared.read(key: userKey) else { return nil }
        return try? JSONDecoder().decode(AuthUser.self, from: data)
    }
}

// MARK: - AuthError

enum AuthError: LocalizedError {
    case invalidCredentials
    case serverError

    var errorDescription: String? {
        switch self {
        case .invalidCredentials:
            return "Correo o contraseña incorrectos"
        case .serverError:
            return "Error del servidor. Intenta de nuevo."
        }
    }
}
