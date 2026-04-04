import SwiftUI

struct DoctorDetailView: View {

    let doctor: Doctor

    @EnvironmentObject private var dataService: HospitalDataService
    @StateObject private var appointmentViewModel = AppointmentViewModel()
    @State private var showingAppointmentSheet = false

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.spacingLarge) {
                profileHeader
                Divider()
                infoSection
                Divider()
                aboutSection
                actionButtons
            }
            .padding(Theme.spacingMedium)
            .padding(.bottom, Theme.spacingXLarge)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(doctor.nombre)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showingAppointmentSheet) {
            NewAppointmentView(
                viewModel: appointmentViewModel,
                onDismiss: { showingAppointmentSheet = false }
            )
            .environmentObject(dataService)
        }
        .alert("Cita Agendada", isPresented: $appointmentViewModel.showConfirmation) {
            Button("Aceptar") {
                appointmentViewModel.reset()
                showingAppointmentSheet = false
            }
        } message: {
            Text("Tu cita ha sido registrada.\nFolio: \(appointmentViewModel.lastFolio)")
        }
        .onAppear {
            appointmentViewModel.selectedDoctor = doctor
            appointmentViewModel.selectedEspecialidad = doctor.especialidad
            appointmentViewModel.selectedSede = doctor.sede
        }
    }

    // MARK: - Profile Header

    private var profileHeader: some View {
        VStack(spacing: Theme.spacingMedium) {
            Text(doctor.initials)
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .frame(width: 80, height: 80)
                .background(Theme.navy)
                .clipShape(Circle())

            Text(doctor.nombre)
                .font(Theme.largeTitleFont)
                .foregroundStyle(Theme.textPrimary)
                .multilineTextAlignment(.center)

            Text(doctor.especialidad)
                .font(Theme.titleFont)
                .foregroundStyle(Theme.green)

            StatusBadge(
                text: doctor.disponible ? "Disponible" : "No disponible",
                color: doctor.disponible ? Theme.green : .red
            )
        }
        .frame(maxWidth: .infinity)
        .padding(.top, Theme.spacingMedium)
    }

    // MARK: - Info Section

    private var infoSection: some View {
        VStack(spacing: Theme.spacingMedium) {
            infoRow(icon: "mappin.and.ellipse", label: "Sede", value: doctor.sede)
            infoRow(icon: "number.circle", label: "Cédula Profesional", value: doctor.cedula)
        }
        .padding(Theme.spacingMedium)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusLarge))
        .cardShadow()
    }

    private func infoRow(icon: String, label: String, value: String) -> some View {
        HStack(spacing: Theme.spacingMedium) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(Theme.navy)
                .frame(width: 32, height: 32)

            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(Theme.captionFont)
                    .foregroundStyle(Theme.textSecondary)

                Text(value)
                    .font(Theme.bodyFont)
                    .foregroundStyle(Theme.textPrimary)
            }

            Spacer()
        }
        .padding(.vertical, 4)
    }

    // MARK: - About Section

    private var aboutSection: some View {
        VStack(alignment: .leading, spacing: Theme.spacingSmall) {
            Text("Acerca del Doctor")
                .font(Theme.titleFont)
                .foregroundStyle(Theme.textPrimary)

            Text(doctor.descripcion)
                .font(Theme.bodyFont)
                .foregroundStyle(Theme.textSecondary)
                .lineSpacing(6)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Theme.spacingMedium)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusLarge))
        .cardShadow()
    }

    // MARK: - Action Buttons

    private var actionButtons: some View {
        VStack(spacing: Theme.spacingMedium) {
            Button {
                showingAppointmentSheet = true
            } label: {
                HStack(spacing: Theme.spacingSmall) {
                    Image(systemName: "calendar.badge.plus")
                    Text("Agendar Cita")
                }
                .font(Theme.headlineFont)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(minHeight: 52)
                .background(doctor.disponible ? Theme.green : Color(.systemGray4))
                .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusMedium))
            }
            .disabled(!doctor.disponible)

            if let phoneURL = URL(string: "tel:3336690700") {
                Link(destination: phoneURL) {
                    HStack(spacing: Theme.spacingSmall) {
                        Image(systemName: "phone.fill")
                        Text("Llamar al Hospital")
                    }
                    .font(Theme.headlineFont)
                    .foregroundStyle(Theme.navy)
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: 52)
                    .background(
                        RoundedRectangle(cornerRadius: Theme.cornerRadiusMedium)
                            .strokeBorder(Theme.navy, lineWidth: 1.5)
                    )
                }
            }
        }
        .padding(.top, Theme.spacingSmall)
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        DoctorDetailView(
            doctor: Doctor(
                id: 1,
                nombre: "Dr. Carlos Méndez Rivera",
                especialidad: "Cardiología",
                cedula: "12345678",
                sede: "Lázaro Cárdenas",
                disponible: true,
                descripcion: "Cardiólogo intervencionista con más de 15 años de experiencia."
            )
        )
        .environmentObject(HospitalDataService())
    }
}
