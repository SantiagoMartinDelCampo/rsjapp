import SwiftUI

struct NewAppointmentView: View {

    @ObservedObject var viewModel: AppointmentViewModel
    @EnvironmentObject private var dataService: HospitalDataService
    let onDismiss: () -> Void

    private var especialidades: [String] {
        dataService.especialidades()
    }

    private var minimumDate: Date {
        Calendar.current.date(byAdding: .day, value: 1, to: Date()) ?? Date()
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Theme.spacing.large) {
                    personalInfoSection
                    locationSection
                    dateSection
                    notesSection
                    submitButton
                }
                .padding(.horizontal, Theme.spacing.medium)
                .padding(.vertical, Theme.spacing.medium)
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
        VStack(spacing: Theme.spacing.medium) {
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
        VStack(spacing: Theme.spacing.medium) {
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
                    .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadius.medium))
                }
                .accessibilityLabel("Seleccionar especialidad médica")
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
            .padding(Theme.spacing.small)
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadius.medium))
        }
    }

    // MARK: - Notes

    private var notesSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            AppointmentSectionHeader(title: "Notas (opcional)")

            TextEditor(text: $viewModel.notes)
                .font(.body)
                .frame(minHeight: 80)
                .padding(Theme.spacing.small)
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadius.medium))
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
                .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadius.medium))
        }
        .disabled(!viewModel.isValid)
        .accessibilityHint(
            viewModel.isValid
                ? "Envía la solicitud de cita"
                : "Completa los campos requeridos para agendar"
        )
        .padding(.bottom, Theme.spacing.medium)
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
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadius.medium))
    }
}

#Preview {
    NewAppointmentView(
        viewModel: AppointmentViewModel(),
        onDismiss: {}
    )
    .environmentObject(HospitalDataService())
}
