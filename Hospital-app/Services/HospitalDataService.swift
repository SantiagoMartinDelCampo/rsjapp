import Foundation
import SwiftUI

@MainActor
final class HospitalDataService: ObservableObject {

    // MARK: - Published State

    @Published var doctors: [Doctor] = []
    @Published var insurers: [Insurer] = []
    @Published var appointments: [Appointment] = []
    @Published var patientRecord: PatientRecord? = nil

    @Published var searchText: String = ""
    @Published var selectedSede: String? = nil
    @Published var selectedEspecialidad: String? = nil

    // MARK: - Init

    init() {
        loadDoctors()
        loadInsurers()
        appointments = Appointment.sampleAppointments
        patientRecord = PatientRecord.sample

        // Load persisted data (falls back to mock if none)
        if let savedAppointments = PersistenceManager.shared.loadAppointments() {
            appointments = savedAppointments
        }
        if let savedRecord = PersistenceManager.shared.loadPatientRecord() {
            patientRecord = savedRecord
        }

        // Start auto backup
        BackupManager.shared.startAutoBackup(dataService: self)
    }

    // MARK: - Filtering

    func filteredDoctors() -> [Doctor] {
        doctors.filter { doctor in
            let matchesSearch = searchText.isEmpty
                || doctor.nombre.localizedCaseInsensitiveContains(searchText)
                || doctor.especialidad.localizedCaseInsensitiveContains(searchText)

            let matchesSede = selectedSede == nil || doctor.sede == selectedSede

            let matchesEspecialidad = selectedEspecialidad == nil || doctor.especialidad == selectedEspecialidad

            return matchesSearch && matchesSede && matchesEspecialidad
        }
    }

    func especialidades() -> [String] {
        Array(Set(doctors.map(\.especialidad))).sorted()
    }

    func filteredInsurers() -> [Insurer] {
        guard let sede = selectedSede else { return insurers }
        return insurers.filter { $0.sede.contains(sede) }
    }

    // MARK: - Booking

    @discardableResult
    func bookAppointment(
        doctorName: String,
        especialidad: String,
        sede: String,
        date: Date,
        notes: String
    ) -> String {
        let timestamp = Int(Date().timeIntervalSince1970)
        let folio = "RSJ-\(timestamp)"

        let appointment = Appointment(
            id: UUID(),
            folio: folio,
            doctorName: doctorName,
            especialidad: especialidad,
            sede: sede,
            date: date,
            status: .scheduled,
            notes: notes
        )

        appointments.append(appointment)
        save()
        return folio
    }

    // MARK: - Persistence

    private func save() {
        PersistenceManager.shared.saveAppointments(appointments)
        PersistenceManager.shared.savePatientRecord(patientRecord)
    }

    // MARK: - Prices

    func pricesByCategory() -> [String: [PriceItem]] {
        Dictionary(grouping: PriceItem.catalog, by: \.category)
    }

    // MARK: - Data Loading

    private func loadDoctors() {
        doctors = [
            Doctor(
                id: 1,
                nombre: "Dr. Carlos Méndez Rivera",
                especialidad: "Cardiología",
                cedula: "8734521",
                sede: "Lázaro Cárdenas",
                disponible: true,
                descripcion: "Cardiólogo intervencionista con más de 15 años de experiencia en diagnóstico y tratamiento de enfermedades cardiovasculares. Especialista en cateterismo cardíaco y angioplastía."
            ),
            Doctor(
                id: 2,
                nombre: "Dra. María Fernanda López García",
                especialidad: "Pediatría",
                cedula: "9215637",
                sede: "Valle Real",
                disponible: true,
                descripcion: "Pediatra certificada con enfoque en desarrollo infantil y neonatología. Atención integral del recién nacido hasta la adolescencia."
            ),
            Doctor(
                id: 3,
                nombre: "Dr. Roberto Sánchez Mora",
                especialidad: "Traumatología y Ortopedia",
                cedula: "7648392",
                sede: "Lázaro Cárdenas",
                disponible: true,
                descripcion: "Especialista en cirugía articular y reemplazo de rodilla y cadera. Amplia experiencia en artroscopía y medicina deportiva."
            ),
            Doctor(
                id: 4,
                nombre: "Dra. Ana Lucía Ramírez Torres",
                especialidad: "Neurología",
                cedula: "8391047",
                sede: "Valle Real",
                disponible: true,
                descripcion: "Neuróloga con subespecialidad en epilepsia y trastornos del movimiento. Manejo integral de cefaleas, Parkinson y esclerosis múltiple."
            ),
            Doctor(
                id: 5,
                nombre: "Dr. José Eduardo Herrera Vega",
                especialidad: "Cirugía General",
                cedula: "6529184",
                sede: "Lázaro Cárdenas",
                disponible: true,
                descripcion: "Cirujano general con especialización en cirugía laparoscópica y mínimamente invasiva. Experiencia en cirugía bariátrica y de hernias complejas."
            ),
            Doctor(
                id: 6,
                nombre: "Dra. Patricia Gómez Ruiz",
                especialidad: "Ginecología y Obstetricia",
                cedula: "7183926",
                sede: "Valle Real",
                disponible: true,
                descripcion: "Ginecóloga obstetra con amplia experiencia en embarazo de alto riesgo y cirugía ginecológica. Certificada en colposcopía y medicina materno-fetal."
            ),
            Doctor(
                id: 7,
                nombre: "Dr. Miguel Ángel Torres Díaz",
                especialidad: "Oncología",
                cedula: "8947261",
                sede: "Lázaro Cárdenas",
                disponible: true,
                descripcion: "Oncólogo médico especializado en tumores sólidos y terapia biológica. Enfoque multidisciplinario en el tratamiento integral del cáncer."
            ),
            Doctor(
                id: 8,
                nombre: "Dra. Laura Beatriz Castillo Flores",
                especialidad: "Medicina Interna",
                cedula: "6273819",
                sede: "Valle Real",
                disponible: true,
                descripcion: "Internista con experiencia en manejo de enfermedades crónicas complejas. Especialista en diabetes, hipertensión y evaluación preoperatoria."
            ),
            Doctor(
                id: 9,
                nombre: "Dr. Fernando Javier Reyes Luna",
                especialidad: "Urología",
                cedula: "7592641",
                sede: "Lázaro Cárdenas",
                disponible: true,
                descripcion: "Urólogo con subespecialidad en endourología y litiasis renal. Experto en cirugía laparoscópica urológica y manejo de próstata."
            ),
            Doctor(
                id: 10,
                nombre: "Dra. Gabriela Montoya Serna",
                especialidad: "Dermatología",
                cedula: "8136472",
                sede: "Valle Real",
                disponible: true,
                descripcion: "Dermatóloga certificada con especialización en dermatoscopía y cirugía dermatológica. Tratamiento de enfermedades de la piel, cabello y uñas."
            ),
            Doctor(
                id: 11,
                nombre: "Dr. Alejandro Navarro Cruz",
                especialidad: "Oftalmología",
                cedula: "6948517",
                sede: "Lázaro Cárdenas",
                disponible: false,
                descripcion: "Oftalmólogo con subespecialidad en retina y vítreo. Especialista en cirugía de catarata, glaucoma y enfermedades degenerativas de la retina."
            ),
            Doctor(
                id: 12,
                nombre: "Dra. Sofía Delgado Paredes",
                especialidad: "Reumatología",
                cedula: "7824163",
                sede: "Valle Real",
                disponible: true,
                descripcion: "Reumatóloga con experiencia en enfermedades autoinmunes, artritis reumatoide y lupus. Manejo integral de patologías del tejido conectivo."
            )
        ]
    }

    private func loadInsurers() {
        insurers = [
            Insurer(id: 1, nombre: "AXA Seguros", nivel: 3, sede: ["Lázaro Cárdenas", "Valle Real"]),
            Insurer(id: 2, nombre: "GNP Seguros", nivel: 3, sede: ["Lázaro Cárdenas", "Valle Real"]),
            Insurer(id: 3, nombre: "MetLife México", nivel: 2, sede: ["Lázaro Cárdenas", "Valle Real"]),
            Insurer(id: 4, nombre: "Qualitas", nivel: 1, sede: ["Lázaro Cárdenas"]),
            Insurer(id: 5, nombre: "Mapfre", nivel: 2, sede: ["Lázaro Cárdenas", "Valle Real"]),
            Insurer(id: 6, nombre: "Allianz México", nivel: 3, sede: ["Valle Real"]),
            Insurer(id: 7, nombre: "BBVA Seguros Salud", nivel: 2, sede: ["Lázaro Cárdenas", "Valle Real"]),
            Insurer(id: 8, nombre: "Cigna", nivel: 3, sede: ["Lázaro Cárdenas", "Valle Real"]),
            Insurer(id: 9, nombre: "BUPA México", nivel: 3, sede: ["Lázaro Cárdenas", "Valle Real"]),
            Insurer(id: 10, nombre: "Humana", nivel: 2, sede: ["Lázaro Cárdenas"]),
            Insurer(id: 11, nombre: "Blue Cross", nivel: 3, sede: ["Valle Real"]),
            Insurer(id: 12, nombre: "Monterrey New York Life", nivel: 2, sede: ["Lázaro Cárdenas", "Valle Real"])
        ]
    }
}
