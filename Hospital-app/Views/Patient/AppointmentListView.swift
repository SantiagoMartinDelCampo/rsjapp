import SwiftUI

struct AppointmentListView: View {

    @EnvironmentObject private var dataService: HospitalDataService
    @StateObject private var viewModel = AppointmentViewModel()
    @State private var showingNewAppointment = false
    @State private var selectedTab = 0

    private var upcomingAppointments: [Appointment] {
        dataService.appointments
            .filter { $0.date > Date() && $0.status != .cancelled && $0.status != .completed }
            .sorted { $0.date < $1.date }
    }

    private var pastAppointments: [Appointment] {
        dataService.appointments
            .filter { $0.date <= Date() || $0.status == .cancelled || $0.status == .completed }
            .sorted { $0.date > $1.date }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                segmentedControl
                appointmentList
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Mis Citas")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showingNewAppointment = true
                    } label: {
                        Image(systemName: "plus")
                            .font(.body.bold())
                            .foregroundStyle(Theme.green)
                    }
                    .accessibilityLabel("Agendar nueva cita")
                }
            }
            .sheet(isPresented: $showingNewAppointment) {
                NewAppointmentView(
                    viewModel: viewModel,
                    onDismiss: { showingNewAppointment = false }
                )
                .environmentObject(dataService)
            }
            .alert("Cita Agendada", isPresented: $viewModel.showConfirmation) {
                Button("Aceptar") {
                    viewModel.reset()
                    showingNewAppointment = false
                }
            } message: {
                Text("Tu cita ha sido registrada.\nFolio: \(viewModel.lastFolio)")
            }
        }
    }

    // MARK: - Segmented Control

    private var segmentedControl: some View {
        Picker("Filtro", selection: $selectedTab) {
            Text("Próximas").tag(0)
            Text("Historial").tag(1)
        }
        .pickerStyle(.segmented)
        .padding(.horizontal, Theme.spacingMedium)
        .padding(.vertical, Theme.spacingSmall)
    }

    // MARK: - Appointment List

    private var appointmentList: some View {
        let appointments = selectedTab == 0 ? upcomingAppointments : pastAppointments

        return Group {
            if appointments.isEmpty {
                emptyListView
            } else {
                ScrollView {
                    LazyVStack(spacing: Theme.spacingMedium) {
                        ForEach(appointments) { appointment in
                            AppointmentCardView(appointment: appointment)
                        }
                    }
                    .padding(.horizontal, Theme.spacingMedium)
                    .padding(.vertical, Theme.spacingSmall)
                }
            }
        }
    }

    private var emptyListView: some View {
        VStack(spacing: Theme.spacingMedium) {
            Spacer()

            Image(systemName: selectedTab == 0 ? "calendar.badge.clock" : "clock.arrow.circlepath")
                .font(.system(size: 56))
                .foregroundStyle(Theme.textSecondary.opacity(0.5))
                .accessibilityHidden(true)

            Text(selectedTab == 0 ? "No tienes citas próximas" : "No hay citas anteriores")
                .font(.headline)
                .foregroundStyle(Theme.textSecondary)

            if selectedTab == 0 {
                Button {
                    showingNewAppointment = true
                } label: {
                    Text("Agendar Cita")
                        .font(.body.bold())
                        .foregroundStyle(.white)
                        .frame(minWidth: 200, minHeight: 48)
                        .background(Theme.green)
                        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusMedium))
                }
                .accessibilityHint("Abre el formulario para agendar una nueva cita")
            }

            Spacer()
        }
    }
}

// MARK: - Appointment Card

private struct AppointmentCardView: View {
    let appointment: Appointment

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.spacingSmall) {
            Text(appointment.folio)
                .font(.caption.monospaced())
                .foregroundStyle(Theme.textSecondary)

            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(appointment.doctorName)
                        .font(.headline)
                        .foregroundStyle(Theme.textPrimary)

                    Text(appointment.especialidad)
                        .font(.subheadline)
                        .foregroundStyle(Theme.green)
                }

                Spacer()

                StatusBadge(
                    text: appointment.status.statusLabel,
                    color: appointment.status.statusColor
                )
            }

            Divider()

            HStack(spacing: Theme.spacingMedium) {
                HStack(spacing: 6) {
                    Image(systemName: "calendar")
                        .font(.subheadline)
                        .foregroundStyle(Theme.textSecondary)

                    Text(appointment.date.formatted(
                        .dateTime
                            .locale(Locale(identifier: "es_MX"))
                            .day().month(.abbreviated)
                            .hour().minute()
                    ))
                    .font(.subheadline)
                    .foregroundStyle(Theme.textSecondary)
                }

                Spacer()

                HStack(spacing: 6) {
                    Image(systemName: "mappin.and.ellipse")
                        .font(.subheadline)
                        .foregroundStyle(Theme.textSecondary)

                    Text(appointment.sede)
                        .font(.subheadline)
                        .foregroundStyle(Theme.textSecondary)
                }
            }
        }
        .padding(Theme.spacingMedium)
        .background(Theme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusLarge))
        .shadow(color: .black.opacity(0.06), radius: 8, y: 4)
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Preview

#Preview {
    AppointmentListView()
        .environmentObject(HospitalDataService())
}
