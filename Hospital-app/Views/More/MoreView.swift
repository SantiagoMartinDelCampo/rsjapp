import SwiftUI

struct MoreView: View {

    var body: some View {
        NavigationStack {
            List {
                hospitalSection
                contactSection
                aboutSection
                legalSection
            }
            .navigationTitle("Más")
        }
    }

    // MARK: - Hospital

    private var hospitalSection: some View {
        Section("Hospital") {
            NavigationLink {
                LocationsView()
            } label: {
                Label("Nuestras Sedes", systemImage: "mappin.and.ellipse")
                    .font(.body)
                    .frame(minHeight: 44)
            }
            .accessibilityHint("Ver las sedes del hospital")

            NavigationLink {
                InsuranceView()
            } label: {
                Label("Aseguradoras", systemImage: "shield.checkered")
                    .font(.body)
                    .frame(minHeight: 44)
            }
            .accessibilityHint("Ver aseguradoras aceptadas")

            NavigationLink {
                PriceListView()
            } label: {
                Label("Lista de Precios", systemImage: "dollarsign.circle")
                    .font(.body)
                    .frame(minHeight: 44)
            }
            .accessibilityHint("Ver precios de servicios médicos")
        }
    }

    // MARK: - Contact

    private var contactSection: some View {
        Section("Contacto") {
            Link(destination: URL(string: "tel:3336690700")!) {
                Label {
                    Text("(33) 3669-0700")
                        .font(.body)
                        .foregroundStyle(Theme.textPrimary)
                } icon: {
                    Image(systemName: "phone.fill")
                        .foregroundStyle(Theme.green)
                }
                .frame(minHeight: 44)
            }
            .accessibilityLabel("Llamar al hospital. Teléfono: 33, 3669, 0700")

            Link(destination: URL(string: "mailto:contacto@realsanjose.com.mx")!) {
                Label {
                    Text("contacto@realsanjose.com.mx")
                        .font(.body)
                        .foregroundStyle(Theme.textPrimary)
                } icon: {
                    Image(systemName: "envelope.fill")
                        .foregroundStyle(Theme.green)
                }
                .frame(minHeight: 44)
            }
            .accessibilityLabel("Enviar correo a contacto arroba realsanjose punto com punto mx")

            Link(destination: URL(string: "https://www.realsanjose.com.mx")!) {
                Label {
                    Text("www.realsanjose.com.mx")
                        .font(.body)
                        .foregroundStyle(Theme.textPrimary)
                } icon: {
                    Image(systemName: "globe")
                        .foregroundStyle(Theme.green)
                }
                .frame(minHeight: 44)
            }
            .accessibilityLabel("Abrir sitio web del hospital")
        }
    }

    // MARK: - About

    private var aboutSection: some View {
        Section("Acerca de") {
            VStack(alignment: .leading, spacing: Theme.spacingSmall) {
                Text("Hospital Real San José")
                    .font(.headline)
                    .foregroundStyle(Theme.navy)

                Text("25+ años brindando atención médica de excelencia en Guadalajara, Jalisco.")
                    .font(.subheadline)
                    .foregroundStyle(Theme.textSecondary)

                Text("Certificación COFEPRIS: 133301201A2898")
                    .font(.caption)
                    .foregroundStyle(Theme.textSecondary)
            }
            .padding(.vertical, Theme.spacingSmall)

            HStack {
                Text("Versión")
                    .font(.body)
                    .foregroundStyle(Theme.textPrimary)
                Spacer()
                Text("1.0.0")
                    .font(.body)
                    .foregroundStyle(Theme.textSecondary)
            }
            .frame(minHeight: 44)
        }
    }

    // MARK: - Legal

    private var legalSection: some View {
        Section("Legal") {
            NavigationLink {
                PlaceholderLegalView(title: "Aviso de Privacidad")
            } label: {
                Text("Aviso de Privacidad")
                    .font(.body)
                    .frame(minHeight: 44)
            }

            NavigationLink {
                PlaceholderLegalView(title: "Términos y Condiciones")
            } label: {
                Text("Términos y Condiciones")
                    .font(.body)
                    .frame(minHeight: 44)
            }
        }
    }
}

// MARK: - Placeholder Legal View

private struct PlaceholderLegalView: View {
    let title: String

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.spacingLarge) {
                Image(systemName: "doc.text")
                    .font(.system(size: 48))
                    .foregroundStyle(Theme.textSecondary.opacity(0.5))
                    .accessibilityHidden(true)

                Text("Contenido próximamente disponible.")
                    .font(.body)
                    .foregroundStyle(Theme.textSecondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.top, 80)
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Preview

#Preview {
    MoreView()
        .environmentObject(HospitalDataService())
}
