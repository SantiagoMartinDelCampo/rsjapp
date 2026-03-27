import Foundation

struct Insurer: Identifiable, Hashable {
    let id: Int
    let nombre: String
    let nivel: Int
    let sede: [String]

    var tierLabel: String {
        switch nivel {
        case 1: return "Básico"
        case 2: return "Intermedio"
        case 3: return "Premium"
        default: return "—"
        }
    }
}
