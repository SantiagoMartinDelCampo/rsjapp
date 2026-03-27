import Foundation

struct PriceItem: Identifiable, Hashable {
    let id: String
    let category: String
    let service: String
    let price: Double
    let notes: String?

    static let catalog: [PriceItem] = [
        // Consulta
        PriceItem(id: "con-01", category: "Consulta", service: "Consulta General", price: 800, notes: nil),
        PriceItem(id: "con-02", category: "Consulta", service: "Consulta de Especialidad", price: 1200, notes: nil),
        PriceItem(id: "con-03", category: "Consulta", service: "Consulta Subespecialidad", price: 1500, notes: "Cardiología, Neurología, Oncología"),

        // Laboratorio
        PriceItem(id: "lab-01", category: "Laboratorio", service: "Biometría Hemática Completa", price: 350, notes: nil),
        PriceItem(id: "lab-02", category: "Laboratorio", service: "Química Sanguínea 6 elementos", price: 520, notes: "Glucosa, urea, creatinina, ácido úrico, colesterol, triglicéridos"),
        PriceItem(id: "lab-03", category: "Laboratorio", service: "Perfil Tiroideo", price: 980, notes: "TSH, T3, T4 libre"),
        PriceItem(id: "lab-04", category: "Laboratorio", service: "Panel de Coagulación", price: 750, notes: "TP, TTPa, INR, fibrinógeno"),
        PriceItem(id: "lab-05", category: "Laboratorio", service: "Marcadores Tumorales", price: 3500, notes: "PSA, CA-125, AFP, ACE"),

        // Imagen
        PriceItem(id: "img-01", category: "Imagen", service: "Rayos X (2 proyecciones)", price: 1200, notes: nil),
        PriceItem(id: "img-02", category: "Imagen", service: "Ultrasonido Abdominal", price: 2500, notes: nil),
        PriceItem(id: "img-03", category: "Imagen", service: "Tomografía Computarizada", price: 5500, notes: "Simple o contrastada"),
        PriceItem(id: "img-04", category: "Imagen", service: "Resonancia Magnética", price: 8000, notes: "Incluye medio de contraste si aplica"),

        // Cirugía
        PriceItem(id: "cir-01", category: "Cirugía", service: "Colecistectomía Laparoscópica", price: 35000, notes: "Incluye honorarios y quirófano"),
        PriceItem(id: "cir-02", category: "Cirugía", service: "Apendicectomía", price: 28000, notes: "Incluye honorarios y quirófano"),
        PriceItem(id: "cir-03", category: "Cirugía", service: "Reemplazo Total de Rodilla", price: 95000, notes: "Incluye prótesis, honorarios y quirófano"),
        PriceItem(id: "cir-04", category: "Cirugía", service: "Cesárea Programada", price: 45000, notes: "Incluye honorarios, quirófano y estancia 2 días"),
        PriceItem(id: "cir-05", category: "Cirugía", service: "Cirugía Bariátrica (Manga Gástrica)", price: 120000, notes: "Paquete integral con seguimiento nutricional"),

        // Hospitalización
        PriceItem(id: "hos-01", category: "Hospitalización", service: "Habitación Estándar (por día)", price: 4500, notes: "Incluye cama acompañante y alimentos"),
        PriceItem(id: "hos-02", category: "Hospitalización", service: "Habitación Premium (por día)", price: 8500, notes: "Suite con sala de estar y servicio personalizado"),
        PriceItem(id: "hos-03", category: "Hospitalización", service: "Terapia Intensiva (por día)", price: 12000, notes: "Monitoreo continuo y atención 1:1"),

        // Urgencias
        PriceItem(id: "urg-01", category: "Urgencias", service: "Atención en Urgencias (Triage Verde)", price: 2500, notes: "No urgente"),
        PriceItem(id: "urg-02", category: "Urgencias", service: "Atención en Urgencias (Triage Amarillo)", price: 4500, notes: "Urgencia moderada"),
        PriceItem(id: "urg-03", category: "Urgencias", service: "Atención en Urgencias (Triage Rojo)", price: 8000, notes: "Emergencia vital")
    ]
}
