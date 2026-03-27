import SwiftUI

final class ServicesViewModel: ObservableObject {

    @Published var services: [HospitalService] = HospitalService.sampleServices
    @Published var searchText: String = ""
    @Published var selectedCategory: String? = nil
    @Published var pricesByCategory: [String: [PriceItem]] = [:]

    var filteredServices: [HospitalService] {
        services.filter { service in
            let matchesSearch = searchText.isEmpty
                || service.name.localizedCaseInsensitiveContains(searchText)
                || service.description.localizedCaseInsensitiveContains(searchText)

            let matchesCategory = selectedCategory == nil
                || service.department == selectedCategory

            return matchesSearch && matchesCategory
        }
    }

    var categories: [String] {
        Array(Set(services.map(\.department)))
            .sorted()
    }

    func loadPrices() {
        pricesByCategory = Dictionary(grouping: PriceItem.catalog, by: \.category)
    }
}
