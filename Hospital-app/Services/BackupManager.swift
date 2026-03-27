import Foundation

@MainActor
final class BackupManager: ObservableObject {

    static let shared = BackupManager()

    @Published var lastBackupDate: Date?
    @Published var backupStatus: BackupStatus = .idle

    private let fileManager = FileManager.default
    private let backupInterval: TimeInterval = 3600 // 1 hour
    private var backupTimer: Timer?

    enum BackupStatus: String {
        case idle = "Inactivo"
        case inProgress = "En progreso"
        case completed = "Completado"
        case failed = "Error"
    }

    private var backupDirectory: URL {
        let documents = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
        let backup = documents.appendingPathComponent("Backups", isDirectory: true)
        try? fileManager.createDirectory(at: backup, withIntermediateDirectories: true)
        return backup
    }

    private init() {
        loadLastBackupDate()
    }

    // MARK: - Auto Backup

    func startAutoBackup(dataService: HospitalDataService) {
        backupTimer?.invalidate()
        backupTimer = Timer.scheduledTimer(withTimeInterval: backupInterval, repeats: true) { [weak self] _ in
            Task { @MainActor [weak self] in
                await self?.performBackup(dataService: dataService)
            }
        }

        // Perform initial backup if needed
        if shouldBackup() {
            Task {
                await performBackup(dataService: dataService)
            }
        }
    }

    func stopAutoBackup() {
        backupTimer?.invalidate()
        backupTimer = nil
    }

    // MARK: - Manual Backup

    func performBackup(dataService: HospitalDataService) async {
        backupStatus = .inProgress

        do {
            let backupData = BackupPayload(
                appointments: dataService.appointments,
                timestamp: Date()
            )

            // Encrypt before saving
            let encrypted = try SecurityManager.shared.encryptObject(backupData)

            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd_HH-mm-ss"
            let filename = "backup_\(dateFormatter.string(from: Date())).enc"
            let fileURL = backupDirectory.appendingPathComponent(filename)

            try encrypted.write(to: fileURL)

            // Clean old backups (keep last 5)
            cleanOldBackups(keep: 5)

            lastBackupDate = Date()
            saveLastBackupDate()
            backupStatus = .completed
        } catch {
            backupStatus = .failed
        }
    }

    // MARK: - Restore

    func restoreLatestBackup() -> BackupPayload? {
        guard let latestFile = getBackupFiles().first else { return nil }

        do {
            let encryptedData = try Data(contentsOf: latestFile)
            return try SecurityManager.shared.decryptObject(BackupPayload.self, from: encryptedData)
        } catch {
            return nil
        }
    }

    // MARK: - Helpers

    private func shouldBackup() -> Bool {
        guard let last = lastBackupDate else { return true }
        return Date().timeIntervalSince(last) > backupInterval
    }

    private func getBackupFiles() -> [URL] {
        let files = (try? fileManager.contentsOfDirectory(at: backupDirectory, includingPropertiesForKeys: [.creationDateKey])) ?? []
        return files
            .filter { $0.pathExtension == "enc" }
            .sorted { url1, url2 in
                let date1 = (try? url1.resourceValues(forKeys: [.creationDateKey]).creationDate) ?? .distantPast
                let date2 = (try? url2.resourceValues(forKeys: [.creationDateKey]).creationDate) ?? .distantPast
                return date1 > date2
            }
    }

    private func cleanOldBackups(keep: Int) {
        let files = getBackupFiles()
        guard files.count > keep else { return }
        for file in files.dropFirst(keep) {
            try? fileManager.removeItem(at: file)
        }
    }

    private func loadLastBackupDate() {
        lastBackupDate = UserDefaults.standard.object(forKey: "lastBackupDate") as? Date
    }

    private func saveLastBackupDate() {
        UserDefaults.standard.set(lastBackupDate, forKey: "lastBackupDate")
    }
}

// MARK: - Backup Payload

struct BackupPayload: Codable {
    let appointments: [Appointment]
    let timestamp: Date
}
