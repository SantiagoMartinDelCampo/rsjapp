import Foundation

struct Doctor: Identifiable, Codable, Hashable {
    let id: Int
    let nombre: String
    let especialidad: String
    let cedula: String
    let sede: String
    let disponible: Bool
    let descripcion: String

    var initials: String {
        nombre.split(separator: " ").prefix(2).compactMap { $0.first }.map(String.init).joined()
    }
}
