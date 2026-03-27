import SwiftUI

struct ServicesView: View {

    @StateObject private var viewModel = ServicesViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Theme.spacingLarge) {
                    searchSection
                    categoryChips
                    resultsHeader
                    serviceGrid
                }
                .padding(.horizontal, Theme.spacingMedium)
                .padding(.bottom, Theme.spacingXLarge)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Servicios")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink(destination: PriceListView()) {
                        Label("Precios", systemImage: "list.bullet.rectangle")
                            .labelStyle(.titleAndIcon)
                            .font(.subheadline)
                            .foregroundStyle(Theme.gold)
                    }
                }
            }
        }
    }

    // MARK: - Search

    private var searchSection: some View {
        SearchBar(text: $viewModel.searchText, placeholder: "Buscar servicio...")
    }

    // MARK: - Category Chips

    private var categoryChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Theme.spacingSmall) {
                chipButton(title: "Todos", isSelected: viewModel.selectedCategory == nil) {
                    viewModel.selectedCategory = nil
                }

                ForEach(viewModel.categories, id: \.self) { category in
                    chipButton(title: category, isSelected: viewModel.selectedCategory == category) {
                        viewModel.selectedCategory = category
                    }
                }
            }
            .padding(.horizontal, 4)
        }
    }

    private func chipButton(title: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(isSelected ? .semibold : .regular)
                .padding(.horizontal, Theme.spacingMedium)
                .padding(.vertical, 10)
                .foregroundStyle(isSelected ? .white : Theme.navy)
                .background(isSelected ? Theme.navy : Color.clear)
                .clipShape(Capsule())
                .overlay(
                    Capsule()
                        .strokeBorder(Theme.navy, lineWidth: 1.5)
                )
        }
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    // MARK: - Results Header

    private var resultsHeader: some View {
        HStack {
            Text("\(viewModel.filteredServices.count) servicios")
                .font(Theme.captionFont)
                .foregroundStyle(Theme.textSecondary)
            Spacer()
        }
    }

    // MARK: - Service Grid

    private var serviceGrid: some View {
        LazyVStack(spacing: Theme.spacingMedium) {
            ForEach(viewModel.filteredServices) { service in
                NavigationLink(destination: ServiceDetailSheet(service: service)) {
                    ServiceCard(service: service)
                }
                .buttonStyle(.plain)
            }
        }
    }
}

// MARK: - Service Card

private struct ServiceCard: View {

    let service: HospitalService

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.spacingMedium) {
            HStack(spacing: Theme.spacingMedium) {
                iconCircle

                VStack(alignment: .leading, spacing: 4) {
                    Text(service.name)
                        .font(Theme.headlineFont)
                        .foregroundStyle(Theme.textPrimary)
                        .multilineTextAlignment(.leading)

                    Text(service.priceRange)
                        .font(.subheadline.weight(.bold))
                        .foregroundStyle(Theme.gold)
                }

                Spacer(minLength: 4)

                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundStyle(Theme.textSecondary)
            }

            Text(service.description)
                .font(Theme.captionFont)
                .foregroundStyle(Theme.textSecondary)
                .lineLimit(3)
                .lineSpacing(3)
                .multilineTextAlignment(.leading)
        }
        .padding(Theme.spacingMedium)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusLarge))
        .cardShadow()
    }

    private var iconCircle: some View {
        Image(systemName: service.icon)
            .font(.system(size: 20))
            .foregroundStyle(.white)
            .frame(width: 44, height: 44)
            .background(Theme.green)
            .clipShape(Circle())
    }
}

// MARK: - Service Detail Sheet

private struct ServiceDetailSheet: View {

    let service: HospitalService

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Theme.spacingLarge) {
                header
                descriptionSection
                detailsSection
                priceSection
            }
            .padding(Theme.spacingMedium)
            .padding(.bottom, Theme.spacingXLarge)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(service.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(spacing: Theme.spacingMedium) {
            Image(systemName: service.icon)
                .font(.system(size: 36))
                .foregroundStyle(.white)
                .frame(width: 72, height: 72)
                .background(Theme.green)
                .clipShape(Circle())

            Text(service.name)
                .font(Theme.largeTitleFont)
                .foregroundStyle(Theme.textPrimary)
                .multilineTextAlignment(.center)

            Text(service.priceRange)
                .font(Theme.titleFont.weight(.bold))
                .foregroundStyle(Theme.gold)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, Theme.spacingMedium)
    }

    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: Theme.spacingSmall) {
            Text("Descripción")
                .font(Theme.titleFont)
                .foregroundStyle(Theme.textPrimary)

            Text(service.description)
                .font(Theme.bodyFont)
                .foregroundStyle(Theme.textSecondary)
                .lineSpacing(6)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Theme.spacingMedium)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusLarge))
        .cardShadow()
    }

    private var detailsSection: some View {
        VStack(alignment: .leading, spacing: Theme.spacingMedium) {
            Text("Incluye")
                .font(Theme.titleFont)
                .foregroundStyle(Theme.textPrimary)

            ForEach(service.details, id: \.self) { detail in
                HStack(alignment: .top, spacing: Theme.spacingSmall) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(Theme.green)
                        .font(.body)

                    Text(detail)
                        .font(Theme.bodyFont)
                        .foregroundStyle(Theme.textSecondary)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Theme.spacingMedium)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusLarge))
        .cardShadow()
    }

    private var priceSection: some View {
        VStack(alignment: .leading, spacing: Theme.spacingSmall) {
            Text("Rango de precios")
                .font(Theme.captionFont)
                .foregroundStyle(Theme.textSecondary)

            Text(service.priceRange)
                .font(Theme.titleFont.weight(.bold))
                .foregroundStyle(Theme.gold)

            Text("Los precios pueden variar. Consulte con su médico.")
                .font(Theme.captionFont)
                .foregroundStyle(Theme.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Theme.spacingMedium)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusLarge))
        .cardShadow()
    }
}

// MARK: - Preview

#Preview {
    ServicesView()
        .environmentObject(HospitalDataService())
}
