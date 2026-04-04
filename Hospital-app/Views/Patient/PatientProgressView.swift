import SwiftUI

struct PatientProgressView: View {

    @EnvironmentObject private var dataService: HospitalDataService
    @StateObject private var viewModel = PatientViewModel()
    @Binding var selectedTab: Int
    @State private var showingAppointments = false

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.record != nil {
                    activeRecordView
                } else {
                    emptyStateView
                }
            }
            .navigationTitle("Mi Salud")
            .background(Color(.systemGroupedBackground))
        }
        .onAppear {
            viewModel.record = dataService.patientRecord
        }
        .sheet(isPresented: $showingAppointments) {
            AppointmentListView()
                .environmentObject(dataService)
        }
    }

    // MARK: - Active Record

    private var activeRecordView: some View {
        ScrollView {
            VStack(spacing: Theme.spacingLarge) {
                patientHeaderCard
                progressSection
                updatesSection
            }
            .padding(.horizontal, Theme.spacingMedium)
            .padding(.bottom, Theme.spacingXLarge)
        }
        .refreshable {
            viewModel.record = dataService.patientRecord
        }
    }

    // MARK: - Patient Header Card

    private var patientHeaderCard: some View {
        VStack(alignment: .leading, spacing: Theme.spacingMedium) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(viewModel.record?.patientName ?? "")
                        .font(.title2.bold())
                        .foregroundStyle(Theme.textPrimary)
                        .accessibilityAddTraits(.isHeader)

                    Text("Habitación \(viewModel.record?.roomNumber ?? "")")
                        .font(.headline)
                        .foregroundStyle(Theme.navy)
                }

                Spacer()

                if let record = viewModel.record {
                    StatusBadge(
                        text: record.status.statusLabel,
                        color: record.status.statusColor
                    )
                }
            }

            Divider()

            VStack(alignment: .leading, spacing: Theme.spacingSmall) {
                InfoRow(icon: "stethoscope", label: viewModel.record?.department ?? "")
                InfoRow(icon: "person.fill", label: viewModel.record?.attendingDoctor ?? "")
            }
        }
        .padding(Theme.spacingMedium)
        .background(Theme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusLarge))
        .shadow(color: .black.opacity(0.06), radius: 8, y: 4)
    }

    // MARK: - Progress Section

    private var progressSection: some View {
        VStack(spacing: Theme.spacingMedium) {
            // Progress bar
            VStack(spacing: Theme.spacingSmall) {
                HStack {
                    Text("Ingreso")
                        .font(.caption)
                        .foregroundStyle(Theme.textSecondary)

                    Spacer()

                    Text("Alta")
                        .font(.caption)
                        .foregroundStyle(Theme.textSecondary)
                }

                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color(.systemGray5))
                            .frame(height: 12)

                        RoundedRectangle(cornerRadius: 6)
                            .fill(Theme.green)
                            .frame(
                                width: geometry.size.width * viewModel.progressPercentage,
                                height: 12
                            )
                            .animation(.easeInOut(duration: 0.6), value: viewModel.progressPercentage)
                    }
                }
                .frame(height: 12)
                .accessibilityElement()
                .accessibilityLabel("Progreso de hospitalización")
                .accessibilityValue("\(Int(viewModel.progressPercentage * 100)) por ciento")
            }

            Text("Días hospitalizado: \(viewModel.daysSinceAdmission)")
                .font(.subheadline.weight(.medium))
                .foregroundStyle(Theme.textSecondary)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(Theme.spacingMedium)
        .background(Theme.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusLarge))
        .shadow(color: .black.opacity(0.06), radius: 8, y: 4)
    }

    // MARK: - Updates Section

    private var updatesSection: some View {
        VStack(alignment: .leading, spacing: Theme.spacingMedium) {
            Text("Historial de Actualizaciones")
                .font(.title3.bold())
                .foregroundStyle(Theme.textPrimary)
                .accessibilityAddTraits(.isHeader)

            filterChips

            timelineList
        }
    }

    private var filterChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Theme.spacingSmall) {
                FilterChip(
                    title: "Todas",
                    isSelected: viewModel.selectedUpdateFilter == nil
                ) {
                    viewModel.selectedUpdateFilter = nil
                }

                ForEach(UpdateType.allCases, id: \.self) { type in
                    FilterChip(
                        title: type.label,
                        isSelected: viewModel.selectedUpdateFilter == type
                    ) {
                        viewModel.selectedUpdateFilter = type
                    }
                }
            }
            .padding(.horizontal, 2)
        }
    }

    private var timelineList: some View {
        LazyVStack(spacing: 0) {
            ForEach(Array(viewModel.filteredUpdates.enumerated()), id: \.element.id) { index, update in
                TimelineRow(
                    update: update,
                    isLast: index == viewModel.filteredUpdates.count - 1
                )
            }
        }
    }

    // MARK: - Empty State

    private var emptyStateView: some View {
        VStack(spacing: Theme.spacingLarge) {
            Spacer()

            Image(systemName: "heart.text.clipboard")
                .font(.system(size: 72))
                .foregroundStyle(Theme.green.opacity(0.5))
                .accessibilityHidden(true)

            VStack(spacing: Theme.spacingSmall) {
                Text("No hay expediente activo")
                    .font(.title3.bold())
                    .foregroundStyle(Theme.textPrimary)

                Text("Cuando tengas un ingreso hospitalario, aquí podrás seguir tu progreso en tiempo real.")
                    .font(.body)
                    .foregroundStyle(Theme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, Theme.spacingXLarge)
            }

            Button {
                showingAppointments = true
            } label: {
                Label("Ver Citas", systemImage: "calendar")
                    .font(.body.bold())
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: 52)
                    .background(Theme.green)
                    .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusMedium))
            }
            .padding(.horizontal, Theme.spacingXLarge)
            .accessibilityHint("Abre la lista de citas médicas")

            Spacer()
        }
    }
}

// MARK: - Supporting Views

private struct InfoRow: View {
    let icon: String
    let label: String

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.subheadline)
                .foregroundStyle(Theme.green)
                .frame(width: 24)

            Text(label)
                .font(.subheadline)
                .foregroundStyle(Theme.textSecondary)
        }
        .accessibilityElement(children: .combine)
    }
}

private struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline.weight(.medium))
                .foregroundStyle(isSelected ? .white : Theme.textPrimary)
                .padding(.horizontal, 14)
                .frame(minHeight: 36)
                .background(isSelected ? Theme.navy : Color(.systemGray6))
                .clipShape(Capsule())
        }
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

private struct TimelineRow: View {
    let update: ProgressUpdate
    let isLast: Bool

    var body: some View {
        HStack(alignment: .top, spacing: Theme.spacingMedium) {
            // Timeline indicator
            VStack(spacing: 0) {
                Circle()
                    .fill(colorForType(update.type))
                    .frame(width: 36, height: 36)
                    .overlay {
                        Image(systemName: update.type.icon)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(.white)
                    }

                if !isLast {
                    Rectangle()
                        .fill(Color(.systemGray4))
                        .frame(width: 2)
                        .frame(minHeight: 40)
                }
            }

            // Content
            VStack(alignment: .leading, spacing: 6) {
                Text(update.title)
                    .font(.headline)
                    .foregroundStyle(Theme.textPrimary)

                Text(update.description)
                    .font(.subheadline)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)

                Text(relativeDate(update.date))
                    .font(.caption)
                    .foregroundStyle(Theme.textSecondary.opacity(0.8))
            }
            .padding(.bottom, isLast ? 0 : Theme.spacingMedium)
        }
        .accessibilityElement(children: .combine)
    }

    private func colorForType(_ type: UpdateType) -> Color {
        switch type {
        case .vitals: return .red
        case .procedure: return .orange
        case .medication: return Theme.green
        case .note: return Theme.navy
        case .discharge: return Theme.gold
        }
    }

    private func relativeDate(_ date: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.locale = Locale(identifier: "es_MX")
        formatter.unitsStyle = .full
        return formatter.localizedString(for: date, relativeTo: Date())
    }
}

// MARK: - UpdateType CaseIterable

extension UpdateType: CaseIterable {
    static var allCases: [UpdateType] {
        [.vitals, .procedure, .medication, .note, .discharge]
    }
}

// MARK: - Preview

#Preview {
    PatientProgressView(selectedTab: .constant(3))
        .environmentObject(HospitalDataService())
}
