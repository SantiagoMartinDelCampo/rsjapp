import UserNotifications
import Foundation

@MainActor
final class NotificationService {
    static let shared = NotificationService()

    private init() {}

    // MARK: - Permission

    func requestPermission() async -> Bool {
        let center = UNUserNotificationCenter.current()
        let settings = await center.notificationSettings()

        switch settings.authorizationStatus {
        case .authorized, .provisional:
            return true
        case .notDetermined:
            return (try? await center.requestAuthorization(options: [.alert, .sound, .badge])) ?? false
        default:
            return false
        }
    }

    // MARK: - Schedule

    func scheduleReminder(for appointment: Appointment) {
        let center = UNUserNotificationCenter.current()

        // 24h reminder
        scheduleNotification(
            center: center,
            identifier: "appt-24h-\(appointment.id.uuidString)",
            title: "Recordatorio de Cita",
            body: "Mañana tienes cita con \(appointment.doctorName) — \(appointment.especialidad)",
            offsetHours: -24,
            from: appointment.date
        )

        // 1h reminder
        scheduleNotification(
            center: center,
            identifier: "appt-1h-\(appointment.id.uuidString)",
            title: "Cita en 1 hora",
            body: "\(appointment.doctorName) · \(appointment.sede)",
            offsetHours: -1,
            from: appointment.date
        )
    }

    func cancelReminder(for appointmentID: UUID) {
        let id = appointmentID.uuidString
        UNUserNotificationCenter.current().removePendingNotificationRequests(
            withIdentifiers: ["appt-24h-\(id)", "appt-1h-\(id)"]
        )
    }

    func cancelAllReminders() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }

    // MARK: - Private

    private func scheduleNotification(
        center: UNUserNotificationCenter,
        identifier: String,
        title: String,
        body: String,
        offsetHours: Int,
        from date: Date
    ) {
        guard let triggerDate = Calendar.current.date(byAdding: .hour, value: offsetHours, to: date),
              triggerDate > Date() else { return }

        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default

        let components = Calendar.current.dateComponents(
            [.year, .month, .day, .hour, .minute],
            from: triggerDate
        )
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)
        let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)

        center.add(request)
    }
}
