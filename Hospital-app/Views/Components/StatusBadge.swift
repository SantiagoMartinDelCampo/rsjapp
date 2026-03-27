import SwiftUI

struct StatusBadge: View {

    let text: String
    let color: Color

    var body: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(color)
                .frame(width: 8, height: 8)

            Text(text)
                .font(.caption.weight(.medium))
                .foregroundStyle(color)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(color.opacity(0.12))
        .clipShape(Capsule())
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Estado: \(text)")
    }
}

#Preview {
    VStack(spacing: 12) {
        StatusBadge(text: "Confirmada", color: Theme.green)
        StatusBadge(text: "Programada", color: Theme.navy)
        StatusBadge(text: "Completada", color: Theme.gold)
        StatusBadge(text: "Cancelada", color: .red)
    }
    .padding()
}
