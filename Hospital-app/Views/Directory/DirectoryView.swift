import SwiftUI

struct DirectoryView: View {

    @EnvironmentObject private var dataService: HospitalDataService
    @StateObject private var viewModel = DirectoryViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Theme.spacingLarge) {
                    searchSection
                    specialtyChips
                    sedePicker
                    resultsHeader
                    doctorList
                }
                .padding(.horizontal, Theme.spacingMedium)
                .padding(.bottom, Theme.spacingXLarge)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Directorio Médico")
            .onAppear {
                viewModel.loadDoctors(from: dataService)
            }
        }
    }

    // MARK: - Search

    private var searchSection: some View {
        SearchBar(text: $viewModel.searchText, placeholder: "Buscar médico o especialidad...")
    }

    // MARK: - Specialty Chips

    private var specialtyChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Theme.spacingSmall) {
                chipButton(title: "Todas", isSelected: viewModel.selectedEspecialidad == nil) {
                    viewModel.selectedEspecialidad = nil
                }

                ForEach(viewModel.especialidades, id: \.self) { especialidad in
                    chipButton(title: especialidad, isSelected: viewModel.selectedEspecialidad == especialidad) {
                        viewModel.selectedEspecialidad = especialidad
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

    // MARK: - Sede Picker

    private var sedePicker: some View {
        Picker("Sede", selection: sedeBinding) {
            Text("Todas").tag("Todas")
            Text("Lázaro Cárdenas").tag("Lázaro Cárdenas")
            Text("Valle Real").tag("Valle Real")
        }
        .pickerStyle(.segmented)
    }

    private var sedeBinding: Binding<String> {
        Binding(
            get: { viewModel.selectedSede ?? "Todas" },
            set: { viewModel.selectedSede = $0 == "Todas" ? nil : $0 }
        )
    }

    // MARK: - Results Header

    private var resultsHeader: some View {
        HStack {
            Text("\(viewModel.filteredDoctors.count) médicos encontrados")
                .font(Theme.captionFont)
                .foregroundStyle(Theme.textSecondary)

            Spacer()

            if viewModel.selectedEspecialidad != nil || viewModel.selectedSede != nil || !viewModel.searchText.isEmpty {
                Button("Limpiar filtros") {
                    viewModel.clearFilters()
                }
                .font(Theme.captionFont)
                .foregroundStyle(Theme.green)
            }
        }
    }

    // MARK: - Doctor List

    @ViewBuilder
    private var doctorList: some View {
        if viewModel.filteredDoctors.isEmpty {
            emptyState
        } else {
            LazyVStack(spacing: Theme.spacingMedium) {
                ForEach(viewModel.filteredDoctors) { doctor in
                    NavigationLink(destination: DoctorDetailView(doctor: doctor)) {
                        DoctorCard(doctor: doctor)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: Theme.spacingMedium) {
            Spacer().frame(height: 40)

            Image(systemName: "magnifyingglass")
                .font(.system(size: 48))
                .foregroundStyle(Theme.textSecondary.opacity(0.5))

            Text("No se encontraron médicos")
                .font(Theme.titleFont)
                .foregroundStyle(Theme.textPrimary)

            Text("Intenta ajustar los filtros o buscar con otros términos.")
                .font(Theme.bodyFont)
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)

            Button("Limpiar filtros") {
                viewModel.clearFilters()
            }
            .font(Theme.headlineFont)
            .foregroundStyle(.white)
            .padding(.horizontal, Theme.spacingLarge)
            .padding(.vertical, 14)
            .background(Theme.navy)
            .clipShape(Capsule())
            .padding(.top, Theme.spacingSmall)

            Spacer().frame(height: 40)
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Doctor Card

private struct DoctorCard: View {

    let doctor: Doctor

    var body: some View {
        HStack(spacing: Theme.spacingMedium) {
            initialsCircle

            VStack(alignment: .leading, spacing: 4) {
                Text(doctor.nombre)
                    .font(Theme.headlineFont)
                    .foregroundStyle(Theme.textPrimary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)

                Text(doctor.especialidad)
                    .font(.subheadline)
                    .foregroundStyle(Theme.green)

                Text(doctor.sede)
                    .font(Theme.captionFont)
                    .foregroundStyle(Theme.textSecondary)
            }

            Spacer(minLength: 4)

            StatusBadge(
                text: doctor.disponible ? "Disponible" : "No disponible",
                color: doctor.disponible ? Theme.green : .red
            )
        }
        .padding(Theme.spacingMedium)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusLarge))
        .cardShadow()
    }

    private var initialsCircle: some View {
        Text(doctor.initials)
            .font(.system(size: 18, weight: .bold, design: .rounded))
            .foregroundStyle(.white)
            .frame(width: 50, height: 50)
            .background(Theme.navy)
            .clipShape(Circle())
    }
}

// MARK: - Preview

#Preview {
    DirectoryView()
        .environmentObject(HospitalDataService())
}
