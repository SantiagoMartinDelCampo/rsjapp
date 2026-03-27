import Foundation

struct HospitalLocation: Identifiable, Hashable {
    let id: String
    let name: String
    let address: String
    let phone: String
    let latitude: Double
    let longitude: Double
    let services: [String]
    let hours: String

    static let locations: [HospitalLocation] = [
        HospitalLocation(
            id: "lazaro-cardenas",
            name: "Lázaro Cárdenas",
            address: "Av. Lázaro Cárdenas 4149, Jardines de San Ignacio, C.P. 45040, Zapopan, Jalisco",
            phone: "(33) 3669-0700",
            latitude: 20.6736,
            longitude: -103.4054,
            services: [
                "Urgencias 24/7",
                "Cirugía General",
                "Cardiología",
                "Traumatología y Ortopedia",
                "Oncología",
                "Urología",
                "Oftalmología",
                "Laboratorio e Imagen",
                "Terapia Intensiva"
            ],
            hours: "24 horas, los 365 días del año"
        ),
        HospitalLocation(
            id: "valle-real",
            name: "Valle Real",
            address: "Av. Central No. 911, Col. Residencial Poniente, C.P. 45136, Zapopan, Jalisco",
            phone: "(33) 3669-0700",
            latitude: 20.7078,
            longitude: -103.4375,
            services: [
                "Urgencias 24/7",
                "Pediatría",
                "Neurología",
                "Ginecología y Obstetricia",
                "Medicina Interna",
                "Dermatología",
                "Reumatología",
                "Laboratorio e Imagen",
                "Rehabilitación Física"
            ],
            hours: "24 horas, los 365 días del año"
        )
    ]
}
