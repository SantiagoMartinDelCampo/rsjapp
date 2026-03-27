import SwiftUI

struct HomeView: View {

    @Binding var selectedTab: Int
    @StateObject private var viewModel = HomeViewModel()
    @EnvironmentObject private var dataService: HospitalDataService
    @State private var showingNewAppointment = false
    @State private var showingPriceList = false

    private let twoColumns = [
        GridItem(.flexible(), spacing: Theme.spacing.medium),
        GridItem(.flexible(), spacing: Theme.spacing.medium)
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Theme.spacing.xlarge) {
                    headerSection
                    statsGrid
                    appointmentsSection
                    quickAccessSection
                    emergencyBanner
                }
                .padding(.horizontal, Theme.spacing.medium)
                .padding(.bottom, Theme.spacing.xlarge)
            }
            .background(Color(.systemGroupedBackground))
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                viewModel.refresh(from: dataService)
            }
            .sheet(isPresented: $showingNewAppointment) {
                NewAppointmentView(
                    viewModel: AppointmentViewModel(),
                    onDismiss: { showingNewAppointment = false }
                )
                .environmentObject(dataService)
            }
            .sheet(isPresented: $showingPriceList) {
                NavigationStack {
                    PriceListView()
                        .environmentObject(dataService)
                }
            }
        }
    }

    // MARK: - Header

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Hospital Real San José")
                .font(.title.bold())
                .foregroundStyle(Theme.navy)
                .accessibilityAddTraits(.isHeader)

            Text("\(viewModel.greeting), Paciente")
                .font(.title3)
                .foregroundStyle(Theme.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, Theme.spacing.medium)
    }

    // MARK: - Stats Grid

    private var statsGrid: some View {
        LazyVGrid(columns: twoColumns, spacing: Theme.spacing.medium) {
            ForEach(viewModel.quickStats, id: \.title) { stat in
                StatCard(icon: stat.icon, value: stat.value, label: stat.title)
            }
        }
    }

    // MARK: - Appointments

    private var appointmentsSection: some View {
        VStack(alignment: .leading, spacing: Theme.spacing.medium) {
            Text("Próximas Citas")
                .font(.title2.bold())
                .foregroundStyle(Theme.textPrimary)
                .accessibilityAddTraits(.isHeader)

            if viewModel.upcomingAppointments.isEmpty {
                emptyAppointmentsCard
            } else {
                ForEach(viewModel.upcomingAppointments) { appointment in
                    AppointmentCard(appointment: appointment)
                }
            }
        }
    }

    private var emptyAppointmentsCard: some View {
        VStack(spacing: Theme.spacing.medium) {
            Image(systemName: "calendar")
                .font(.system(size: 36))
                .foregroundStyle(Theme.textSecondary)

            Text("No tienes citas próximas")
                .font(.body)
                .foregroundStyle(Theme.textSecondary)

            Button {
                showingNewAppointment = true
            } label: {
                Text("Agendar Cita")
                    .font(.body.bold())
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: 48)
                    .background(Theme.green)
                    .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadius.medium))
            }
            .accessibilityHint("Abre la pantalla para agendar una nueva cita médica")
        }
        .modifier(CardModifier())
    }

    // MARK: - Quick Access

    private var quickAccessSection: some View {
        VStack(alignment: .leading, spacing: Theme.spacing.medium) {
            Text("Acceso Rápido")
                .font(.title2.bold())
                .foregroundStyle(Theme.textPrimary)
                .accessibilityAddTraits(.isHeader)

            LazyVGrid(columns: twoColumns, spacing: Theme.spacing.medium) {
                QuickAccessButton(title: "Agendar Cita", icon: "calendar.badge.plus") {
                    showingNewAppointment = true
                }
                QuickAccessButton(title: "Ver Precios", icon: "dollarsign.circle") {
                    showingPriceList = true
                }
                QuickAccessButton(title: "Directorio Médico", icon: "stethoscope") {
                    selectedTab = 1
                }
                QuickAccessButton(title: "Mi Expediente", icon: "folder.fill") {
                    selectedTab = 3
                }
            }
        }
    }

    // MARK: - Emergency Banner

    private var emergencyBanner: some View {
        Group {
            if let phoneURL = URL(string: "tel:3336690700") {
                Link(destination: phoneURL) {
                    emergencyBannerContent
                }
            } else {
                emergencyBannerContent
            }
        }
        .accessibilityLabel("Llamar a emergencias. Teléfono: 33, 3669, 0700")
    }

    private var emergencyBannerContent: some View {
        HStack(spacing: Theme.spacing.medium) {
            Image(systemName: "phone.fill")
                .font(.title2)
                .foregroundStyle(.white)
                .frame(width: 48, height: 48)
                .background(Theme.green)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 2) {
                Text("Emergencias 24/7")
                    .font(.headline)
                    .foregroundStyle(.white)

                Text("(33) 3669-0700")
                    .font(.title3.bold())
                    .foregroundStyle(.white)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.body.bold())
                .foregroundStyle(.white.opacity(0.7))
        }
        .padding(Theme.spacing.medium)
        .background(Theme.navy)
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadius.large))
    }
}

// MARK: - Subviews

private struct StatCard: View {
    let icon: String
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(Theme.green)

            Text(value)
                .font(.title.bold())
                .foregroundStyle(Theme.navy)

            Text(label)
                .font(.subheadline)
                .foregroundStyle(Theme.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .frame(minHeight: 110)
        .modifier(CardModifier())
        .accessibilityElement(children: .combine)
    }
}

private struct AppointmentCard: View {
    let appointment: Appointment

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(appointment.doctorName)
                        .font(.headline)
                        .foregroundStyle(Theme.textPrimary)

                    Text(appointment.especialidad)
                        .font(.subheadline)
                        .foregroundStyle(Theme.textSecondary)
                }

                Spacer()

                StatusBadge(
                    text: appointment.status.statusLabel,
                    color: appointment.status.statusColor
                )
            }

            Divider()

            HStack(spacing: 6) {
                Image(systemName: "calendar")
                    .font(.subheadline)
                    .foregroundStyle(Theme.textSecondary)

                Text(appointment.date.formatted(
                    .dateTime
                        .locale(Locale(identifier: "es_MX"))
                        .day().month(.wide).year()
                        .hour().minute()
                ))
                .font(.subheadline)
                .foregroundStyle(Theme.textSecondary)
            }
        }
        .modifier(CardModifier())
        .accessibilityElement(children: .combine)
    }
}

private struct QuickAccessButton: View {
    let title: String
    let icon: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(Theme.green)

                Text(title)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(Theme.textPrimary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .frame(minHeight: 90)
            .modifier(CardModifier())
        }
        .accessibilityHint("Abre la sección de \(title)")
    }
}

// MARK: - Preview

#Preview {
    HomeView(selectedTab: .constant(0))
        .environmentObject(HospitalDataService())
}
