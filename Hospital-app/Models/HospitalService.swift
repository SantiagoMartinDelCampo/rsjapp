import Foundation

struct HospitalService: Identifiable, Hashable {
    let id: String
    let name: String
    let icon: String
    let description: String
    let department: String
    let priceRange: String
    let details: [String]

    static let sampleServices: [HospitalService] = [
        HospitalService(
            id: "cardiologia",
            name: "Cardiología",
            icon: "heart.fill",
            description: "Diagnóstico y tratamiento de enfermedades del corazón y sistema cardiovascular.",
            department: "Cardiología",
            priceRange: "$8,000 - $45,000 MXN",
            details: [
                "Electrocardiogramas y pruebas de esfuerzo",
                "Ecocardiografía y cateterismo cardíaco",
                "Tratamiento de arritmias e insuficiencia cardíaca",
                "Rehabilitación cardiovascular personalizada"
            ]
        ),
        HospitalService(
            id: "traumatologia",
            name: "Traumatología y Ortopedia",
            icon: "figure.walk",
            description: "Atención especializada en lesiones musculoesqueléticas, fracturas y cirugía articular.",
            department: "Traumatología y Ortopedia",
            priceRange: "$10,000 - $80,000 MXN",
            details: [
                "Cirugía artroscópica y reemplazo articular",
                "Tratamiento de fracturas y lesiones deportivas",
                "Rehabilitación física postoperatoria",
                "Ortopedia pediátrica y del adulto mayor"
            ]
        ),
        HospitalService(
            id: "neurologia",
            name: "Neurología",
            icon: "brain.head.profile",
            description: "Evaluación y tratamiento de trastornos del sistema nervioso central y periférico.",
            department: "Neurología",
            priceRange: "$6,000 - $35,000 MXN",
            details: [
                "Electroencefalografía y estudios de conducción nerviosa",
                "Tratamiento de migraña, epilepsia y Parkinson",
                "Evaluación neurocognitiva integral",
                "Manejo de accidentes cerebrovasculares"
            ]
        ),
        HospitalService(
            id: "pediatria",
            name: "Pediatría",
            icon: "figure.child",
            description: "Cuidado integral de la salud infantil desde el nacimiento hasta la adolescencia.",
            department: "Pediatría",
            priceRange: "$3,000 - $15,000 MXN",
            details: [
                "Consulta pediátrica y control del niño sano",
                "Vacunación y esquemas de inmunización",
                "Atención de urgencias pediátricas 24/7",
                "Neonatología y cuidados intensivos neonatales"
            ]
        ),
        HospitalService(
            id: "oncologia",
            name: "Oncología",
            icon: "cross.vial.fill",
            description: "Diagnóstico, tratamiento y seguimiento de enfermedades oncológicas con enfoque multidisciplinario.",
            department: "Oncología",
            priceRange: "$15,000 - $120,000 MXN",
            details: [
                "Quimioterapia y terapia biológica",
                "Cirugía oncológica mínimamente invasiva",
                "Programas de detección temprana de cáncer",
                "Acompañamiento psicológico y cuidados paliativos"
            ]
        ),
        HospitalService(
            id: "urgencias",
            name: "Urgencias 24/7",
            icon: "cross.case.fill",
            description: "Servicio de urgencias disponible las 24 horas con atención inmediata y equipo especializado.",
            department: "Urgencias",
            priceRange: "$2,500 - $25,000 MXN",
            details: [
                "Atención de emergencias médicas y traumáticas",
                "Triage profesional con tiempos de respuesta óptimos",
                "Unidad de choque y reanimación equipada",
                "Ambulancia y traslados interhospitalarios"
            ]
        ),
        HospitalService(
            id: "cirugia-general",
            name: "Cirugía General",
            icon: "scissors",
            description: "Procedimientos quirúrgicos abiertos y laparoscópicos con tecnología de vanguardia.",
            department: "Cirugía General",
            priceRange: "$12,000 - $65,000 MXN",
            details: [
                "Cirugía laparoscópica y mínimamente invasiva",
                "Colecistectomía, apendicectomía y hernias",
                "Cirugía bariátrica y metabólica",
                "Quirófanos equipados con tecnología de última generación"
            ]
        ),
        HospitalService(
            id: "ginecologia",
            name: "Ginecología y Obstetricia",
            icon: "figure.dress.line.vertical.figure",
            description: "Atención integral de la salud femenina, embarazo, parto y cuidado prenatal.",
            department: "Ginecología y Obstetricia",
            priceRange: "$5,000 - $45,000 MXN",
            details: [
                "Control prenatal y ultrasonido obstétrico",
                "Parto natural y cesárea en suites de maternidad",
                "Colposcopía y detección de cáncer cervicouterino",
                "Planificación familiar y salud reproductiva"
            ]
        ),
        HospitalService(
            id: "medicina-interna",
            name: "Medicina Interna",
            icon: "stethoscope",
            description: "Diagnóstico y manejo de enfermedades complejas del adulto con enfoque integral.",
            department: "Medicina Interna",
            priceRange: "$3,000 - $12,000 MXN",
            details: [
                "Manejo de diabetes, hipertensión y enfermedades crónicas",
                "Evaluación preoperatoria y chequeos ejecutivos",
                "Atención de pacientes hospitalizados",
                "Coordinación multidisciplinaria de tratamientos"
            ]
        ),
        HospitalService(
            id: "gastroenterologia",
            name: "Gastroenterología",
            icon: "cross.fill",
            description: "Diagnóstico y tratamiento de enfermedades del aparato digestivo y hígado.",
            department: "Gastroenterología",
            priceRange: "$4,000 - $20,000 MXN",
            details: [
                "Endoscopía y colonoscopía diagnóstica y terapéutica",
                "Tratamiento de reflujo, gastritis y úlceras",
                "Manejo de enfermedades hepáticas y biliares",
                "Detección temprana de cáncer colorrectal"
            ]
        ),
        HospitalService(
            id: "urologia",
            name: "Urología",
            icon: "drop.fill",
            description: "Atención especializada del sistema urinario y reproductor masculino.",
            department: "Urología",
            priceRange: "$5,000 - $30,000 MXN",
            details: [
                "Cirugía urológica laparoscópica y endoscópica",
                "Tratamiento de litiasis renal y próstata",
                "Evaluación y manejo de incontinencia urinaria",
                "Detección temprana de cáncer de próstata"
            ]
        ),
        HospitalService(
            id: "laboratorio",
            name: "Laboratorio e Imagen",
            icon: "testtube.2",
            description: "Estudios de laboratorio clínico y diagnóstico por imagen con resultados oportunos.",
            department: "Laboratorio e Imagen",
            priceRange: "$500 - $8,000 MXN",
            details: [
                "Análisis clínicos, biometría hemática y química sanguínea",
                "Tomografía, resonancia magnética y rayos X",
                "Ultrasonido y mastografía digital",
                "Entrega de resultados en línea"
            ]
        )
    ]
}
