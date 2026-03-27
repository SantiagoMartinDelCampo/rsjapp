import SwiftUI

@MainActor
final class DirectoryViewModel: ObservableObject {

    @Published var searchText: String = ""
    @Published var selectedEspecialidad: String? = nil
    @Published var selectedSede: String? = nil

    var allDoctors: [Doctor] = []

    var filteredDoctors: [Doctor] {
        allDoctors.filter { doctor in
            let matchesSearch = searchText.isEmpty
                || doctor.nombre.localizedCaseInsensitiveContains(searchText)
                || doctor.especialidad.localizedCaseInsensitiveContains(searchText)

            let matchesEspecialidad = selectedEspecialidad == nil
                || doctor.especialidad == selectedEspecialidad

            let matchesSede = selectedSede == nil
                || doctor.sede == selectedSede

            return matchesSearch && matchesEspecialidad && matchesSede
        }
    }

    var especialidades: [String] {
        Array(Set(allDoctors.map(\.especialidad)))
            .sorted()
    }

    var sedes: [String] {
        ["Lázaro Cárdenas", "Valle Real"]
    }

    func loadDoctors(from service: HospitalDataService) {
        allDoctors = service.doctors
    }

    func clearFilters() {
        searchText = ""
        selectedEspecialidad = nil
        selectedSede = nil
    }
}
