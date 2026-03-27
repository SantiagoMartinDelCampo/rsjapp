import SwiftUI
import MapKit

struct LocationsView: View {

    private let locations = HospitalLocation.locations

    var body: some View {
        ScrollView {
            LazyVStack(spacing: Theme.spacingLarge) {
                ForEach(locations) { location in
                    LocationCard(location: location)
                }
            }
            .padding(.horizontal, Theme.spacingMedium)
            .padding(.vertical, Theme.spacingMedium)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Nuestras Sedes")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Location Card

private struct LocationCard: View {
    let location: HospitalLocation
    @State private var showAllServices = false

    private var region: MKCoordinateRegion {
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(
                latitude: location.latitude,
                longitude: location.longitude
            ),
            span: MKCoordinateSpan(latitudeDelta: 0.008, longitudeDelta: 0.008)
        )
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Map
            mapSection

            // Content
            VStack(alignment: .leading, spacing: Theme.spacingMedium) {
                // Name
                Text(location.name)
                    .font(.title2.bold())
                    .foregroundStyle(Theme.navy)
                    .accessibilityAddTraits(.isHeader)

                Divider()

                // Address
                DetailRow(icon: "mappin.and.ellipse", text: location.address)

                // Phone
                if let phoneURL = URL(string: "tel:\(location.phone.filter { $0.isNumber })") {
                    Link(destination: phoneURL) {
                        DetailRow(icon: "phone.fill", text: location.phone, tappable: true)
                    }
                    .accessibilityLabel("Llamar a sede \(location.name). Teléfono: \(location.phone)")
                }

                // Hours
                DetailRow(icon: "clock.fill", text: location.hours)

                Divider()

                // Services
                servicesSection
            }
            .padding(Theme.spacingMedium)
        }
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusLarge))
        .shadow(color: .black.opacity(0.06), radius: 8, y: 4)
    }

    // MARK: - Map

    private var mapSection: some View {
        Map(initialPosition: .region(region)) {
            Marker(
                location.name,
                systemImage: "cross.fill",
                coordinate: CLLocationCoordinate2D(
                    latitude: location.latitude,
                    longitude: location.longitude
                )
            )
            .tint(Theme.navy)
        }
        .frame(height: 200)
        .clipShape(
            UnevenRoundedRectangle(
                topLeadingRadius: Theme.cornerRadiusLarge,
                topTrailingRadius: Theme.cornerRadiusLarge
            )
        )
        .allowsHitTesting(false)
        .accessibilityLabel("Mapa de la sede \(location.name)")
    }

    // MARK: - Services

    private var servicesSection: some View {
        VStack(alignment: .leading, spacing: Theme.spacingSmall) {
            HStack {
                Text("Servicios disponibles")
                    .font(.headline)
                    .foregroundStyle(Theme.textPrimary)

                Spacer()

                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        showAllServices.toggle()
                    }
                } label: {
                    Image(systemName: showAllServices ? "chevron.up" : "chevron.down")
                        .font(.caption.bold())
                        .foregroundStyle(Theme.textSecondary)
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel(showAllServices ? "Ocultar servicios" : "Mostrar todos los servicios")
            }

            let servicesToShow = showAllServices ? location.services : Array(location.services.prefix(4))

            FlowLayout(spacing: Theme.spacingSmall) {
                ForEach(servicesToShow, id: \.self) { service in
                    ServiceChip(text: service)
                }
            }

            if !showAllServices && location.services.count > 4 {
                Text("+\(location.services.count - 4) más")
                    .font(.caption)
                    .foregroundStyle(Theme.green)
            }
        }
    }
}

// MARK: - Detail Row

private struct DetailRow: View {
    let icon: String
    let text: String
    var tappable: Bool = false

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .font(.body)
                .foregroundStyle(Theme.green)
                .frame(width: 24)

            Text(text)
                .font(.subheadline)
                .foregroundStyle(tappable ? Theme.navy : Theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(minHeight: 44)
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Service Chip

private struct ServiceChip: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.caption.weight(.medium))
            .foregroundStyle(Theme.navy)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Theme.navy.opacity(0.08))
            .clipShape(Capsule())
    }
}

// MARK: - Flow Layout

private struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = computeLayout(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = computeLayout(proposal: proposal, subviews: subviews)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(
                at: CGPoint(x: bounds.minX + position.x, y: bounds.minY + position.y),
                proposal: .unspecified
            )
        }
    }

    private struct LayoutResult {
        var positions: [CGPoint]
        var size: CGSize
    }

    private func computeLayout(proposal: ProposedViewSize, subviews: Subviews) -> LayoutResult {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var currentX: CGFloat = 0
        var currentY: CGFloat = 0
        var lineHeight: CGFloat = 0
        var maxX: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)

            if currentX + size.width > maxWidth, currentX > 0 {
                currentX = 0
                currentY += lineHeight + spacing
                lineHeight = 0
            }

            positions.append(CGPoint(x: currentX, y: currentY))
            lineHeight = max(lineHeight, size.height)
            currentX += size.width + spacing
            maxX = max(maxX, currentX - spacing)
        }

        return LayoutResult(
            positions: positions,
            size: CGSize(width: maxX, height: currentY + lineHeight)
        )
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        LocationsView()
    }
}
