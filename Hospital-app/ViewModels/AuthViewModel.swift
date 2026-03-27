import Foundation

@MainActor
final class AuthViewModel: ObservableObject {

    @Published var email = ""
    @Published var password = ""
    @Published var nombre = ""
    @Published var confirmPassword = ""
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var showRegister = false

    private let authService: AuthService

    init(authService: AuthService) {
        self.authService = authService
    }

    var loginValid: Bool {
        !email.trimmingCharacters(in: .whitespaces).isEmpty && password.count >= 1
    }

    var registerValid: Bool {
        !nombre.trimmingCharacters(in: .whitespaces).isEmpty
            && !email.trimmingCharacters(in: .whitespaces).isEmpty
            && password.count >= 6
            && password == confirmPassword
    }

    func login() async {
        guard loginValid else { return }
        isLoading = true
        errorMessage = nil

        do {
            try await authService.login(email: email, password: password)
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func register() async {
        guard registerValid else { return }
        isLoading = true
        errorMessage = nil

        do {
            try await authService.register(nombre: nombre, email: email, password: password)
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func switchMode() {
        email = ""
        password = ""
        nombre = ""
        confirmPassword = ""
        errorMessage = nil
        showRegister.toggle()
    }
}
