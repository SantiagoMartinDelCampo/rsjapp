import SwiftUI

struct InsuranceView: View {

    @EnvironmentObject private var dataService: HospitalDataService
    @State private var selectedSede = 0 // 0 = Todas, 1 = Lázaro Cárdenas, 2 = Valle Real

    private let sedeOptions = ["Todas", "Lázaro Cárdenas", "Valle Real"]

    private var filteredInsurers: [Insurer] {
        switch selectedSede {
        case 1:
            return dataService.insurers.filter { $0.sede.contains("Lázaro Cárdenas") }
        case 2:
            return dataService.insurers.filter { $0.sede.contains("Valle Real") }
        default:
            return dataService.insurers
        }
    }

    private var premiumInsurers: [Insurer] {
        filteredInsurers.filter { $0.nivel == 3 }.sorted { $0.nombre < $1.nombre }
    }

    private var intermedioInsurers: [Insurer] {
        filteredInsurers.filter { $0.nivel == 2 }.sorted { $0.nombre < $1.nombre }
    }

    private var basicoInsurers: [Insurer] {
        filteredInsurers.filter { $0.nivel == 1 }.sorted { $0.nombre < $1.nombre }
    }

    var body: some View {
        List {
            // Sede filter
            Section {
                Picker("Sede", selection: $selectedSede) {
                    ForEach(0..<sedeOptions.count, id: \.self) { index in
                        Text(sedeOptions[index]).tag(index)
                    }
                }
                .pickerStyle(.segmented)
                .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
            }

            // Premium
            if !premiumInsurers.isEmpty {
                Section {
                    ForEach(premiumInsurers) { insurer in
                        InsurerRow(insurer: insurer)
                    }
                } header: {
                    TierHeader(title: "Premium", color: Theme.gold)
                }
            }

            // Intermedio
            if !intermedioInsurers.isEmpty {
                Section {
                    ForEach(intermedioInsurers) { insurer in
                        InsurerRow(insurer: insurer)
                    }
                } header: {
                    TierHeader(title: "Intermedio", color: Theme.green)
                }
            }

            // Básico
            if !basicoInsurers.isEmpty {
                Section {
                    ForEach(basicoInsurers) { insurer in
                        InsurerRow(insurer: insurer)
                    }
                } header: {
                    TierHeader(title: "Básico", color: Theme.navy)
                }
            }

            // Footer
            Section {
                Text("La cobertura puede variar según su póliza. Consulte con su aseguradora para confirmar los servicios cubiertos.")
                    .font(.caption)
                    .foregroundStyle(Theme.textSecondary)
            }
        }
        .navigationTitle("Aseguradoras")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Tier Header

private struct TierHeader: View {
    let title: String
    let color: Color

    var body: some View {
        HStack(spacing: 8) {
            Circle()
                .fill(color)
                .frame(width: 10, height: 10)

            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(color)
                .textCase(nil)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Nivel \(title)")
    }
}

// MARK: - Insurer Row

private struct InsurerRow: View {
    let insurer: Insurer

    var body: some View {
        HStack(spacing: Theme.spacingMedium) {
            VStack(alignment: .leading, spacing: 6) {
                Text(insurer.nombre)
                    .font(.body)
                    .foregroundStyle(Theme.textPrimary)

                // Location chips
                HStack(spacing: 6) {
                    ForEach(insurer.sede, id: \.self) { sede in
                        SedeChip(text: sede)
                    }
                }
            }

            Spacer()

            TierBadge(insurer: insurer)
        }
        .frame(minHeight: 52)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(insurer.nombre), nivel \(insurer.tierLabel), disponible en \(insurer.sede.joined(separator: " y "))")
    }
}

// MARK: - Tier Badge

private struct TierBadge: View {
    let insurer: Insurer

    private var color: Color {
        switch insurer.nivel {
        case 3: return Theme.gold
        case 2: return Theme.green
        default: return Theme.navy
        }
    }

    var body: some View {
        Text(insurer.tierLabel)
            .font(.caption.weight(.semibold))
            .foregroundStyle(color)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(color.opacity(0.12))
            .clipShape(Capsule())
    }
}

// MARK: - Sede Chip

private struct SedeChip: View {
    let text: String

    var body: some View {
        HStack(spacing: 3) {
            Image(systemName: "mappin")
                .font(.system(size: 8))

            Text(text)
                .font(.caption2)
        }
        .foregroundStyle(Theme.textSecondary)
        .padding(.horizontal, 6)
        .padding(.vertical, 3)
        .background(Color(.systemGray6))
        .clipShape(Capsule())
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        InsuranceView()
            .environmentObject(HospitalDataService())
    }
}
