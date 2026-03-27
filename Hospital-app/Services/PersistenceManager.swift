import Foundation

@MainActor
final class PersistenceManager {

    static let shared = PersistenceManager()

    private let fileManager = FileManager.default

    private var dataDirectory: URL {
        let documents = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
        let data = documents.appendingPathComponent("AppData", isDirectory: true)
        try? fileManager.createDirectory(at: data, withIntermediateDirectories: true)
        return data
    }

    private init() {}

    // MARK: - Save (Encrypted)

    func saveAppointments(_ appointments: [Appointment]) {
        save(appointments, filename: "appointments.enc")
    }

    func savePatientRecord(_ record: PatientRecord?) {
        guard let record else { return }
        save(record, filename: "patient_record.enc")
    }

    // MARK: - Load (Decrypted)

    func loadAppointments() -> [Appointment]? {
        load([Appointment].self, filename: "appointments.enc")
    }

    func loadPatientRecord() -> PatientRecord? {
        load(PatientRecord.self, filename: "patient_record.enc")
    }

    // MARK: - Generic Encrypted I/O

    private func save<T: Encodable>(_ object: T, filename: String) {
        do {
            let encrypted = try SecurityManager.shared.encryptObject(object)
            let url = dataDirectory.appendingPathComponent(filename)
            try encrypted.write(to: url)
        } catch {
            print("[PersistenceManager] Save error: \(error.localizedDescription)")
        }
    }

    private func load<T: Decodable>(_ type: T.Type, filename: String) -> T? {
        let url = dataDirectory.appendingPathComponent(filename)
        guard fileManager.fileExists(atPath: url.path) else { return nil }

        do {
            let data = try Data(contentsOf: url)
            return try SecurityManager.shared.decryptObject(type, from: data)
        } catch {
            print("[PersistenceManager] Load error: \(error.localizedDescription)")
            return nil
        }
    }

    // MARK: - Clear All Data

    func clearAllData() {
        try? fileManager.removeItem(at: dataDirectory)
    }
}
