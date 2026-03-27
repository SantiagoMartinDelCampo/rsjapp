import Foundation
import SwiftUI

// MARK: - UpdateType

enum UpdateType: String, Codable {
    case vitals
    case procedure
    case medication
    case note
    case discharge

    var icon: String {
        switch self {
        case .vitals: return "heart.text.square"
        case .procedure: return "scissors"
        case .medication: return "pill.fill"
        case .note: return "note.text"
        case .discharge: return "door.left.hand.open"
        }
    }

    var label: String {
        switch self {
        case .vitals: return "Signos Vitales"
        case .procedure: return "Procedimiento"
        case .medication: return "Medicamento"
        case .note: return "Nota Médica"
        case .discharge: return "Alta Médica"
        }
    }
}

// MARK: - ProgressUpdate

struct ProgressUpdate: Identifiable, Codable, Hashable {
    let id: UUID
    let date: Date
    let title: String
    let description: String
    let type: UpdateType

    static func == (lhs: ProgressUpdate, rhs: ProgressUpdate) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

// MARK: - PatientStatus

enum PatientStatus: String, Codable, CaseIterable {
    case admitted
    case inTreatment
    case recovery
    case discharged

    var statusLabel: String {
        switch self {
        case .admitted: return "Ingresado"
        case .inTreatment: return "En Tratamiento"
        case .recovery: return "Recuperación"
        case .discharged: return "Alta"
        }
    }

    var statusColor: Color {
        switch self {
        case .admitted: return Color(red: 0.04, green: 0.15, blue: 0.25)
        case .inTreatment: return .orange
        case .recovery: return Color(red: 0.10, green: 0.48, blue: 0.36)
        case .discharged: return Color(red: 0.77, green: 0.64, blue: 0.35)
        }
    }
}

// MARK: - PatientRecord

struct PatientRecord: Identifiable, Codable, Hashable {
    let id: UUID
    let patientName: String
    let admissionDate: Date
    let department: String
    let attendingDoctor: String
    let status: PatientStatus
    let updates: [ProgressUpdate]
    let roomNumber: String

    static func == (lhs: PatientRecord, rhs: PatientRecord) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    static let sample: PatientRecord = {
        let calendar = Calendar.current
        let now = Date()
        let admissionDate = calendar.date(byAdding: .day, value: -5, to: now)!

        let updates: [ProgressUpdate] = [
            ProgressUpdate(
                id: UUID(),
                date: admissionDate,
                title: "Ingreso hospitalario",
                description: "Paciente ingresado para cirugía programada de reemplazo de rodilla derecha. Signos vitales estables: PA 120/80, FC 72, Temp 36.5°C, SatO2 98%.",
                type: .note
            ),
            ProgressUpdate(
                id: UUID(),
                date: calendar.date(byAdding: .hour, value: 4, to: admissionDate)!,
                title: "Signos vitales de ingreso",
                description: "PA 118/78 mmHg, FC 70 lpm, FR 16 rpm, Temp 36.4°C, SatO2 99%. Paciente estable, en ayuno para cirugía.",
                type: .vitals
            ),
            ProgressUpdate(
                id: UUID(),
                date: calendar.date(byAdding: .day, value: 1, to: admissionDate)!,
                title: "Evaluación prequirúrgica",
                description: "Laboratorios completos dentro de parámetros normales. Riesgo quirúrgico ASA II. Autorización de anestesiología para procedimiento. Se inicia profilaxis antibiótica con cefalosporina.",
                type: .medication
            ),
            ProgressUpdate(
                id: UUID(),
                date: calendar.date(byAdding: .day, value: 1, to: calendar.date(byAdding: .hour, value: 8, to: admissionDate)!)!,
                title: "Artroplastía total de rodilla derecha",
                description: "Procedimiento realizado sin complicaciones bajo anestesia regional. Tiempo quirúrgico: 2 horas 15 minutos. Prótesis colocada exitosamente. Sangrado estimado: 350 ml.",
                type: .procedure
            ),
            ProgressUpdate(
                id: UUID(),
                date: calendar.date(byAdding: .day, value: 2, to: admissionDate)!,
                title: "Signos vitales postquirúrgicos",
                description: "PA 125/82 mmHg, FC 78 lpm, FR 18 rpm, Temp 37.1°C, SatO2 97%. Dolor controlado con analgesia IV. Herida quirúrgica limpia sin datos de sangrado activo.",
                type: .vitals
            ),
            ProgressUpdate(
                id: UUID(),
                date: calendar.date(byAdding: .day, value: 3, to: admissionDate)!,
                title: "Inicio de rehabilitación",
                description: "Paciente inicia movilización asistida con andadera. Tolerando vía oral. Se ajusta esquema de analgesia a vía oral. Evolución favorable.",
                type: .note
            ),
            ProgressUpdate(
                id: UUID(),
                date: calendar.date(byAdding: .day, value: 4, to: admissionDate)!,
                title: "Administración de enoxaparina",
                description: "Se continúa profilaxis antitrombótica con enoxaparina 40 mg SC cada 24 hrs. Medias de compresión graduada. Sin datos de trombosis venosa profunda.",
                type: .medication
            ),
            ProgressUpdate(
                id: UUID(),
                date: calendar.date(byAdding: .day, value: 5, to: admissionDate)!,
                title: "Signos vitales - día 5",
                description: "PA 122/76 mmHg, FC 68 lpm, FR 14 rpm, Temp 36.6°C, SatO2 99%. Paciente deambula con apoyo. Herida en buena evolución. Se valora alta para mañana.",
                type: .vitals
            )
        ]

        return PatientRecord(
            id: UUID(),
            patientName: "Juan Carlos Hernández Rojas",
            admissionDate: admissionDate,
            department: "Traumatología y Ortopedia",
            attendingDoctor: "Dr. Roberto Sánchez Mora",
            status: .recovery,
            updates: updates,
            roomNumber: "304-A"
        )
    }()
}
