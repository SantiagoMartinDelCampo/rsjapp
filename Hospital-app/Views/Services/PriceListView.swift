import SwiftUI

struct PriceListView: View {

    @StateObject private var viewModel = ServicesViewModel()
    @State private var searchText: String = ""

    private var groupedPrices: [(category: String, items: [PriceItem])] {
        let filtered = PriceItem.catalog.filter { item in
            searchText.isEmpty
                || item.service.localizedCaseInsensitiveContains(searchText)
                || item.category.localizedCaseInsensitiveContains(searchText)
        }

        let grouped = Dictionary(grouping: filtered, by: \.category)
        return grouped
            .map { (category: $0.key, items: $0.value) }
            .sorted { $0.category < $1.category }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.spacingLarge) {
                searchSection

                if groupedPrices.isEmpty {
                    emptyState
                } else {
                    priceCategories
                }

                disclaimer
            }
            .padding(.horizontal, Theme.spacingMedium)
            .padding(.bottom, Theme.spacingXLarge)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Lista de Precios")
        .navigationBarTitleDisplayMode(.large)
    }

    // MARK: - Search

    private var searchSection: some View {
        SearchBar(text: $searchText, placeholder: "Buscar servicio o categoría...")
    }

    // MARK: - Price Categories

    private var priceCategories: some View {
        LazyVStack(spacing: Theme.spacingLarge) {
            ForEach(groupedPrices, id: \.category) { group in
                categorySection(title: group.category, items: group.items)
            }
        }
    }

    private func categorySection(title: String, items: [PriceItem]) -> some View {
        VStack(alignment: .leading, spacing: Theme.spacingMedium) {
            HStack {
                Text(title)
                    .font(Theme.titleFont)
                    .foregroundStyle(Theme.navy)

                Spacer()

                Text("\(items.count)")
                    .font(Theme.captionFont)
                    .foregroundStyle(Theme.textSecondary)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Theme.navy.opacity(0.1))
                    .clipShape(Capsule())
            }
            .padding(.horizontal, Theme.spacingMedium)

            VStack(spacing: 0) {
                ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
                    priceRow(item: item)

                    if index < items.count - 1 {
                        Divider()
                            .padding(.horizontal, Theme.spacingMedium)
                    }
                }
            }
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusLarge))
            .cardShadow()
        }
    }

    private func priceRow(item: PriceItem) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(alignment: .top) {
                Text(item.service)
                    .font(Theme.bodyFont)
                    .foregroundStyle(Theme.textPrimary)
                    .multilineTextAlignment(.leading)

                Spacer(minLength: Theme.spacingMedium)

                Text(formattedPrice(item.price))
                    .font(.body.weight(.bold))
                    .foregroundStyle(Theme.gold)
                    .layoutPriority(1)
            }

            if let notes = item.notes {
                Text(notes)
                    .font(Theme.captionFont)
                    .foregroundStyle(Theme.textSecondary)
                    .lineSpacing(2)
            }
        }
        .padding(.horizontal, Theme.spacingMedium)
        .padding(.vertical, 14)
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: Theme.spacingMedium) {
            Spacer().frame(height: 40)

            Image(systemName: "magnifyingglass")
                .font(.system(size: 48))
                .foregroundStyle(Theme.textSecondary.opacity(0.5))

            Text("Sin resultados")
                .font(Theme.titleFont)
                .foregroundStyle(Theme.textPrimary)

            Text("No se encontraron servicios con ese término.")
                .font(Theme.bodyFont)
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)

            Spacer().frame(height: 40)
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Disclaimer

    private var disclaimer: some View {
        VStack(spacing: Theme.spacingSmall) {
            Divider()
                .padding(.bottom, Theme.spacingSmall)

            Image(systemName: "info.circle")
                .font(.title3)
                .foregroundStyle(Theme.textSecondary)

            Text("Los precios son aproximados y pueden variar según el caso clínico. Consulte con su médico para un presupuesto personalizado.")
                .font(Theme.captionFont)
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
                .lineSpacing(4)
        }
        .padding(Theme.spacingMedium)
    }

    // MARK: - Helpers

    private func formattedPrice(_ price: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "MXN"
        formatter.currencySymbol = "$"
        formatter.maximumFractionDigits = 0
        formatter.locale = Locale(identifier: "es_MX")
        let formatted = formatter.string(from: NSNumber(value: price)) ?? "$\(Int(price))"
        return "\(formatted) MXN"
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        PriceListView()
    }
}
