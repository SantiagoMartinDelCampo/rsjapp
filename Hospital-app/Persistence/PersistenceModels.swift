import SwiftData
import Foundation

// MARK: - CachedDoctor

@Model
final class CachedDoctor {
    var id: Int
    var nombre: String
    var especialidad: String
    var cedula: String
    var sede: String
    var disponible: Bool
    var descripcion: String
    var updatedAt: Date

    init(from doctor: Doctor) {
        self.id = doctor.id
        self.nombre = doctor.nombre
        self.especialidad = doctor.especialidad
        self.cedula = doctor.cedula
        self.sede = doctor.sede
        self.disponible = doctor.disponible
        self.descripcion = doctor.descripcion
        self.updatedAt = Date()
    }

    var asDomain: Doctor {
        Doctor(
            id: id,
            nombre: nombre,
            especialidad: especialidad,
            cedula: cedula,
            sede: sede,
            disponible: disponible,
            descripcion: descripcion
        )
    }
}

// MARK: - CachedAppointment

@Model
final class CachedAppointment {
    var appointmentID: String
    var folio: String
    var doctorName: String
    var especialidad: String
    var sede: String
    var date: Date
    var statusRaw: String
    var notes: String
    var updatedAt: Date

    init(from appointment: Appointment) {
        self.appointmentID = appointment.id.uuidString
        self.folio = appointment.folio
        self.doctorName = appointment.doctorName
        self.especialidad = appointment.especialidad
        self.sede = appointment.sede
        self.date = appointment.date
        self.statusRaw = appointment.status.rawValue
        self.notes = appointment.notes
        self.updatedAt = Date()
    }

    var asDomain: Appointment {
        Appointment(
            id: UUID(uuidString: appointmentID) ?? UUID(),
            folio: folio,
            doctorName: doctorName,
            especialidad: especialidad,
            sede: sede,
            date: date,
            status: AppointmentStatus(rawValue: statusRaw) ?? .scheduled,
            notes: notes
        )
    }
}

// MARK: - CachedInsurer

@Model
final class CachedInsurer {
    var id: Int
    var nombre: String
    var nivel: Int
    var sedeList: String  // JSON-encoded [String]
    var updatedAt: Date

    init(from insurer: Insurer) {
        self.id = insurer.id
        self.nombre = insurer.nombre
        self.nivel = insurer.nivel
        self.sedeList = (try? String(data: JSONEncoder().encode(insurer.sede), encoding: .utf8)) ?? "[]"
        self.updatedAt = Date()
    }

    var asDomain: Insurer {
        let sede = (try? JSONDecoder().decode([String].self, from: sedeList.data(using: .utf8) ?? Data())) ?? []
        return Insurer(id: id, nombre: nombre, nivel: nivel, sede: sede)
    }
}

// MARK: - Container Configuration

extension ModelContainer {
    static var hospital: ModelContainer = {
        let schema = Schema([CachedDoctor.self, CachedAppointment.self, CachedInsurer.self])
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        return (try? ModelContainer(for: schema, configurations: [config]))
            ?? (try! ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)]))
    }()
}
