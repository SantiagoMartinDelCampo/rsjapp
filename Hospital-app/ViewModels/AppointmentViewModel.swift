import SwiftUI

@MainActor
final class AppointmentViewModel: ObservableObject {

    @Published var nombre: String = ""
    @Published var telefono: String = ""
    @Published var email: String = ""
    @Published var selectedDoctor: Doctor? = nil
    @Published var selectedSede: String = "Lázaro Cárdenas"
    @Published var selectedEspecialidad: String = ""
    @Published var selectedDate: Date = Date()
    @Published var notes: String = ""
    @Published var showConfirmation: Bool = false
    @Published var lastFolio: String = ""

    var isValid: Bool {
        !nombre.trimmingCharacters(in: .whitespaces).isEmpty
            && !selectedEspecialidad.trimmingCharacters(in: .whitespaces).isEmpty
            && selectedDate > Date()
    }

    func submitAppointment(to service: HospitalDataService) {
        guard isValid else { return }

        let doctorName = selectedDoctor?.nombre ?? "Por asignar"
        let folio = service.bookAppointment(
            doctorName: doctorName,
            especialidad: selectedEspecialidad,
            sede: selectedSede,
            date: selectedDate,
            notes: notes
        )

        lastFolio = folio
        showConfirmation = true
    }

    func reset() {
        nombre = ""
        telefono = ""
        email = ""
        selectedDoctor = nil
        selectedSede = "Lázaro Cárdenas"
        selectedEspecialidad = ""
        selectedDate = Date()
        notes = ""
        showConfirmation = false
        lastFolio = ""
    }
}
