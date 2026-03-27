import Foundation
import SwiftUI

enum AppointmentStatus: String, Codable, CaseIterable {
    case scheduled = "scheduled"
    case confirmed = "confirmed"
    case completed = "completed"
    case cancelled = "cancelled"

    var statusColor: Color {
        switch self {
        case .scheduled: return Color(red: 0.04, green: 0.15, blue: 0.25)
        case .confirmed: return Color(red: 0.10, green: 0.48, blue: 0.36)
        case .completed: return Color(red: 0.77, green: 0.64, blue: 0.35)
        case .cancelled: return .red
        }
    }

    var statusLabel: String {
        switch self {
        case .scheduled: return "Programada"
        case .confirmed: return "Confirmada"
        case .completed: return "Completada"
        case .cancelled: return "Cancelada"
        }
    }
}

struct Appointment: Identifiable, Codable, Hashable {
    let id: UUID
    let folio: String
    let doctorName: String
    let especialidad: String
    let sede: String
    let date: Date
    let status: AppointmentStatus
    let notes: String

    static let sampleAppointments: [Appointment] = {
        let calendar = Calendar.current
        let now = Date()

        return [
            Appointment(
                id: UUID(),
                folio: "RSJ-20260315001",
                doctorName: "Dr. Carlos Méndez Rivera",
                especialidad: "Cardiología",
                sede: "Lázaro Cárdenas",
                date: calendar.date(byAdding: .day, value: -5, to: now)!,
                status: .completed,
                notes: "Electrocardiograma de control. Resultados normales."
            ),
            Appointment(
                id: UUID(),
                folio: "RSJ-20260318002",
                doctorName: "Dra. María Fernanda López García",
                especialidad: "Pediatría",
                sede: "Valle Real",
                date: calendar.date(byAdding: .day, value: -2, to: now)!,
                status: .cancelled,
                notes: "Paciente reagendó por motivos personales."
            ),
            Appointment(
                id: UUID(),
                folio: "RSJ-20260320003",
                doctorName: "Dr. Roberto Sánchez Mora",
                especialidad: "Traumatología y Ortopedia",
                sede: "Lázaro Cárdenas",
                date: calendar.date(byAdding: .day, value: 2, to: now)!,
                status: .confirmed,
                notes: "Revisión postoperatoria de rodilla derecha."
            ),
            Appointment(
                id: UUID(),
                folio: "RSJ-20260325004",
                doctorName: "Dra. Laura Beatriz Castillo Flores",
                especialidad: "Medicina Interna",
                sede: "Valle Real",
                date: calendar.date(byAdding: .day, value: 7, to: now)!,
                status: .scheduled,
                notes: "Chequeo general anual. Llevar estudios de laboratorio recientes."
            )
        ]
    }()
}
