import SwiftUI

final class PatientViewModel: ObservableObject {

    @Published var record: PatientRecord? = PatientRecord.sample
    @Published var selectedUpdateFilter: UpdateType? = nil

    var filteredUpdates: [ProgressUpdate] {
        guard let updates = record?.updates else { return [] }

        let filtered: [ProgressUpdate]
        if let filter = selectedUpdateFilter {
            filtered = updates.filter { $0.type == filter }
        } else {
            filtered = updates
        }

        return filtered.sorted { $0.date > $1.date }
    }

    var daysSinceAdmission: Int {
        guard let record else { return 0 }
        let calendar = Calendar.current
        let components = calendar.dateComponents([.day], from: record.admissionDate, to: Date())
        return max(components.day ?? 0, 0)
    }

    var progressPercentage: Double {
        guard let record else { return 0 }
        switch record.status {
        case .admitted:
            return 0.15
        case .inTreatment:
            return 0.45
        case .recovery:
            return 0.75
        case .discharged:
            return 1.0
        }
    }
}
