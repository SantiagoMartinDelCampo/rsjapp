import SwiftUI

struct NewAppointmentView: View {

    @ObservedObject var viewModel: AppointmentViewModel
    @EnvironmentObject private var dataService: HospitalDataService
    let onDismiss: () -> Void

    private var especialidades: [String] {
        dataService.especialidades()
    }

    private var availableDoctors: [Doctor] {
        dataService.doctors.filter { doctor in
            let matchesSede = doctor.sede == viewModel.selectedSede
            let matchesEspecialidad = viewModel.selectedEspecialidad.isEmpty
                || doctor.especialidad == viewModel.selectedEspecialidad
            return matchesSede && matchesEspecialidad && doctor.disponible
        }
    }

    private var minimumDate: Date {
        Calendar.current.date(byAdding: .day, value: 1, to: Date()) ?? Date()
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Theme.spacingLarge) {
                    personalInfoSection
                    locationSection
                    dateSection
                    notesSection
                    submitButton
                }
                .padding(.horizontal, Theme.spacingMedium)
                .padding(.vertical, Theme.spacingMedium)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Nueva Cita")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") {
                        viewModel.reset()
                        onDismiss()
                    }
                }
            }
        }
    }

    // MARK: - Personal Info

    private var personalInfoSection: some View {
        VStack(spacing: Theme.spacingMedium) {
            AppointmentSectionHeader(title: "Datos Personales")

            AppointmentFormField(
                icon: "person.fill",
                placeholder: "Nombre completo",
                text: $viewModel.nombre
            )
            AppointmentFormField(
                icon: "envelope.fill",
                placeholder: "Correo electrónico",
                text: $viewModel.email,
                keyboardType: .emailAddress
            )
            AppointmentFormField(
                icon: "phone.fill",
                placeholder: "Teléfono",
                text: $viewModel.telefono,
                keyboardType: .phonePad
            )
        }
    }

    // MARK: - Location

    private var locationSection: some View {
        VStack(spacing: Theme.spacingMedium) {
            AppointmentSectionHeader(title: "Consulta")

            VStack(alignment: .leading, spacing: 6) {
                Text("Sede")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(Theme.textSecondary)

                Picker("Sede", selection: $viewModel.selectedSede) {
                    Text("Lázaro Cárdenas").tag("Lázaro Cárdenas")
                    Text("Valle Real").tag("Valle Real")
                }
                .pickerStyle(.segmented)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("Especialidad")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(Theme.textSecondary)

                Menu {
                    ForEach(especialidades, id: \.self) { especialidad in
                        Button(especialidad) {
                            viewModel.selectedEspecialidad = especialidad
                        }
                    }
                } label: {
                    HStack {
                        Text(
                            viewModel.selectedEspecialidad.isEmpty
                                ? "Seleccionar especialidad"
                                : viewModel.selectedEspecialidad
                        )
                        .font(.body)
                        .foregroundStyle(
                            viewModel.selectedEspecialidad.isEmpty
                                ? Theme.textSecondary
                                : Theme.textPrimary
                        )
                        Spacer()
                        Image(systemName: "chevron.up.chevron.down")
                            .font(.caption)
                            .foregroundStyle(Theme.textSecondary)
                    }
                    .padding(.horizontal, 14)
                    .frame(minHeight: 48)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusMedium))
                }
                .accessibilityLabel("Seleccionar especialidad médica")
                .onChange(of: viewModel.selectedEspecialidad) { _, _ in
                    viewModel.selectedDoctor = nil
                }
                .onChange(of: viewModel.selectedSede) { _, _ in
                    viewModel.selectedDoctor = nil
                }
            }

            if !viewModel.selectedEspecialidad.isEmpty {
                doctorPickerSection
            }
        }
    }

    // MARK: - Doctor Picker

    private var doctorPickerSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Médico")
                .font(.subheadline.weight(.medium))
                .foregroundStyle(Theme.textSecondary)

            if availableDoctors.isEmpty {
                HStack(spacing: 10) {
                    Image(systemName: "info.circle")
                        .foregroundStyle(Theme.textSecondary)
                    Text("No hay médicos disponibles para esta selección")
                        .font(.subheadline)
                        .foregroundStyle(Theme.textSecondary)
                }
                .padding(.horizontal, 14)
                .frame(minHeight: 48)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusMedium))
            } else {
                Menu {
                    ForEach(availableDoctors) { doctor in
                        Button {
                            viewModel.selectedDoctor = doctor
                        } label: {
                            HStack {
                                Text(doctor.nombre)
                                if viewModel.selectedDoctor?.id == doctor.id {
                                    Image(systemName: "checkmark")
                                }
                            }
                        }
                    }
                } label: {
                    HStack {
                        Text(viewModel.selectedDoctor?.nombre ?? "Seleccionar médico")
                            .font(.body)
                            .foregroundStyle(
                                viewModel.selectedDoctor == nil
                                    ? Theme.textSecondary
                                    : Theme.textPrimary
                            )
                        Spacer()
                        Image(systemName: "chevron.up.chevron.down")
                            .font(.caption)
                            .foregroundStyle(Theme.textSecondary)
                    }
                    .padding(.horizontal, 14)
                    .frame(minHeight: 48)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusMedium))
                }
                .accessibilityLabel("Seleccionar médico")
            }
        }
    }

    // MARK: - Date

    private var dateSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            AppointmentSectionHeader(title: "Fecha y Hora")

            DatePicker(
                "Selecciona fecha",
                selection: $viewModel.selectedDate,
                in: minimumDate...,
                displayedComponents: [.date, .hourAndMinute]
            )
            .datePickerStyle(.graphical)
            .environment(\.locale, Locale(identifier: "es_MX"))
            .tint(Theme.green)
            .padding(Theme.spacingSmall)
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusMedium))
        }
    }

    // MARK: - Notes

    private var notesSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            AppointmentSectionHeader(title: "Notas (opcional)")

            TextEditor(text: $viewModel.notes)
                .font(.body)
                .frame(minHeight: 80)
                .padding(Theme.spacingSmall)
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusMedium))
                .scrollContentBackground(.hidden)
        }
    }

    // MARK: - Submit

    private var submitButton: some View {
        Button {
            viewModel.submitAppointment(to: dataService)
            Task {
                await NotificationService.shared.scheduleReminder(
                    for: dataService.appointments.last ?? Appointment(
                        id: UUID(), folio: "", doctorName: "", especialidad: "",
                        sede: "", date: viewModel.selectedDate, status: .scheduled, notes: ""
                    )
                )
            }
        } label: {
            Text("Agendar Cita")
                .font(.body.bold())
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(minHeight: 52)
                .background(viewModel.isValid ? Theme.green : Color(.systemGray4))
                .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusMedium))
        }
        .disabled(!viewModel.isValid)
        .accessibilityHint(
            viewModel.isValid
                ? "Envía la solicitud de cita"
                : "Completa los campos requeridos para agendar"
        )
        .padding(.bottom, Theme.spacingMedium)
    }
}

// MARK: - Shared Form Components

struct AppointmentSectionHeader: View {
    let title: String

    var body: some View {
        Text(title)
            .font(.headline)
            .foregroundStyle(Theme.textPrimary)
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityAddTraits(.isHeader)
    }
}

struct AppointmentFormField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.body)
                .foregroundStyle(Theme.green)
                .frame(width: 24)

            TextField(placeholder, text: $text)
                .font(.body)
                .keyboardType(keyboardType)
                .autocorrectionDisabled()
        }
        .padding(.horizontal, 14)
        .frame(minHeight: 52)
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusMedium))
    }
}

#Preview {
    NewAppointmentView(
        viewModel: AppointmentViewModel(),
        onDismiss: {}
    )
    .environmentObject(HospitalDataService())
}
