import SwiftUI

struct CardModifier: ViewModifier {

    func body(content: Content) -> some View {
        content
            .padding(Theme.spacing.medium)
            .background(Theme.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadius.large))
            .shadow(color: .black.opacity(0.06), radius: 8, y: 4)
    }
}

extension View {

    func cardStyle() -> some View {
        modifier(CardModifier())
    }
}

#Preview {
    VStack {
        Text("Contenido de ejemplo")
            .frame(maxWidth: .infinity)
            .cardStyle()
    }
    .padding()
}
