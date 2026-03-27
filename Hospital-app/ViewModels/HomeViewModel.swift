import SwiftUI

final class HomeViewModel: ObservableObject {

    @Published var greeting: String = ""
    @Published var upcomingAppointments: [Appointment] = []
    @Published var quickStats: [(title: String, value: String, icon: String)] = []

    init() {
        updateGreeting()
        loadQuickStats()
    }

    @MainActor
    func refresh(from service: HospitalDataService) {
        updateGreeting()

        let now = Date()
        upcomingAppointments = service.appointments
            .filter { $0.date > now && $0.status != .cancelled }
            .sorted { $0.date < $1.date }
            .prefix(2)
            .map { $0 }
    }

    // MARK: - Private

    private func updateGreeting() {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 6..<12:
            greeting = "Buenos días"
        case 12..<20:
            greeting = "Buenas tardes"
        default:
            greeting = "Buenas noches"
        }
    }

    private func loadQuickStats() {
        quickStats = [
            (title: "Especialistas", value: "30+", icon: "stethoscope"),
            (title: "Sedes", value: "2", icon: "building.2"),
            (title: "Urgencias", value: "24/7", icon: "cross.case"),
            (title: "Años", value: "25+", icon: "calendar")
        ]
    }
}
