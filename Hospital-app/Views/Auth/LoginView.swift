import SwiftUI

struct LoginView: View {

    @EnvironmentObject private var authService: AuthService
    @StateObject private var viewModel: AuthViewModel

    init(authService: AuthService) {
        _viewModel = StateObject(wrappedValue: AuthViewModel(authService: authService))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.spacing.xlarge) {
                logoSection
                    .padding(.top, Theme.spacing.xlarge)

                if viewModel.showRegister {
                    registerForm
                } else {
                    loginForm
                }
            }
            .padding(.horizontal, Theme.spacing.medium)
            .padding(.bottom, Theme.spacing.xlarge)
        }
        .background(Color(.systemGroupedBackground))
    }

    // MARK: - Logo

    private var logoSection: some View {
        VStack(spacing: Theme.spacing.medium) {
            Image(systemName: "cross.fill")
                .font(.system(size: 36))
                .foregroundStyle(.white)
                .frame(width: 76, height: 76)
                .background(Theme.navy)
                .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadius.xlarge))

            Text("Hospital Real San José")
                .font(.title.bold())
                .foregroundStyle(Theme.navy)
                .multilineTextAlignment(.center)

            Text(viewModel.showRegister ? "Crear cuenta" : "Iniciar sesión")
                .font(.title3)
                .foregroundStyle(Theme.textSecondary)
        }
    }

    // MARK: - Login Form

    private var loginForm: some View {
        VStack(spacing: Theme.spacing.medium) {
            VStack(spacing: Theme.spacing.small) {
                authField(
                    icon: "envelope.fill",
                    placeholder: "Correo electrónico",
                    text: $viewModel.email,
                    keyboardType: .emailAddress
                )
                authField(
                    icon: "lock.fill",
                    placeholder: "Contraseña",
                    text: $viewModel.password,
                    isSecure: true
                )
            }

            errorLabel

            Button {
                Task { await viewModel.login() }
            } label: {
                primaryButtonLabel("Iniciar Sesión")
            }
            .disabled(!viewModel.loginValid || viewModel.isLoading)

            Button {
                viewModel.switchMode()
            } label: {
                Text("¿No tienes cuenta? **Regístrate**")
                    .font(.subheadline)
                    .foregroundStyle(Theme.navy)
            }
        }
    }

    // MARK: - Register Form

    private var registerForm: some View {
        VStack(spacing: Theme.spacing.medium) {
            VStack(spacing: Theme.spacing.small) {
                authField(icon: "person.fill", placeholder: "Nombre completo", text: $viewModel.nombre)
                authField(
                    icon: "envelope.fill",
                    placeholder: "Correo electrónico",
                    text: $viewModel.email,
                    keyboardType: .emailAddress
                )
                authField(
                    icon: "lock.fill",
                    placeholder: "Contraseña (mín. 6 caracteres)",
                    text: $viewModel.password,
                    isSecure: true
                )
                authField(
                    icon: "lock.fill",
                    placeholder: "Confirmar contraseña",
                    text: $viewModel.confirmPassword,
                    isSecure: true
                )
            }

            errorLabel

            Button {
                Task { await viewModel.register() }
            } label: {
                primaryButtonLabel("Crear Cuenta")
            }
            .disabled(!viewModel.registerValid || viewModel.isLoading)

            Button {
                viewModel.switchMode()
            } label: {
                Text("¿Ya tienes cuenta? **Inicia sesión**")
                    .font(.subheadline)
                    .foregroundStyle(Theme.navy)
            }
        }
    }

    // MARK: - Reusable Components

    @ViewBuilder
    private var errorLabel: some View {
        if let message = viewModel.errorMessage {
            Text(message)
                .font(.caption)
                .foregroundStyle(.red)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    @ViewBuilder
    private func primaryButtonLabel(_ title: String) -> some View {
        Group {
            if viewModel.isLoading {
                ProgressView().tint(.white)
            } else {
                Text(title).font(.body.bold())
            }
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
        .frame(minHeight: 52)
        .background(Theme.green)
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadius.medium))
    }

    @ViewBuilder
    private func authField(
        icon: String,
        placeholder: String,
        text: Binding<String>,
        keyboardType: UIKeyboardType = .default,
        isSecure: Bool = false
    ) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.body)
                .foregroundStyle(Theme.green)
                .frame(width: 24)

            if isSecure {
                SecureField(placeholder, text: text)
                    .font(.body)
            } else {
                TextField(placeholder, text: text)
                    .font(.body)
                    .keyboardType(keyboardType)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
            }
        }
        .padding(.horizontal, 14)
        .frame(minHeight: 52)
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadius.medium))
    }
}

#Preview {
    let authService = AuthService()
    LoginView(authService: authService)
        .environmentObject(authService)
}
