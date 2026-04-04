import SwiftUI

struct TermsConditionsView: View {

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Theme.spacingLarge) {
                header
                appPurpose
                userRequirements
                medicalDisclaimer
                appointmentTerms
                intellectualProperty
                liabilityLimitations
                serviceModifications
                userObligations
                accountTermination
                governingLaw
                contact
                footer
            }
            .padding(.horizontal, Theme.spacingMedium)
            .padding(.vertical, Theme.spacingLarge)
        }
        .navigationTitle("Términos y Condiciones")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Header

    private var header: some View {
        VStack(alignment: .leading, spacing: Theme.spacingSmall) {
            Text("Términos y Condiciones de Uso")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(Theme.navy)

            Text("Última actualización: 29 de marzo de 2026")
                .font(.caption)
                .foregroundStyle(Theme.textSecondary)

            Text("Los presentes Términos y Condiciones (en adelante, los \"Términos\") regulan el acceso y uso de la aplicación móvil de Hospital Real San José (en adelante, la \"Aplicación\"). Al descargar, instalar o utilizar la Aplicación, usted acepta quedar vinculado por estos Términos. Si no está de acuerdo con alguno de ellos, le solicitamos abstenerse de utilizar la Aplicación.")
                .font(.body)
                .foregroundStyle(Theme.textSecondary)
        }
    }

    // MARK: - Sections

    private var appPurpose: some View {
        legalSection(title: "I. Objeto de la Aplicación") {
            Text("La Aplicación es una herramienta digital desarrollada por Hospital Real San José con el propósito de facilitar a los usuarios el acceso a los siguientes servicios:")

            bulletList([
                "Consulta del directorio médico y especialidades disponibles.",
                "Agendamiento y gestión de citas médicas.",
                "Acceso a información general sobre los servicios del hospital.",
                "Consulta de ubicaciones, horarios y datos de contacto de nuestras sedes.",
                "Consulta de aseguradoras convenidas y listas de precios de referencia.",
                "Recepción de notificaciones y recordatorios relacionados con su atención médica."
            ])

            Text("La Aplicación es un canal complementario de comunicación y gestión. No constituye ni sustituye la relación médico-paciente, ni la atención médica presencial.")
                .font(.callout)
                .foregroundStyle(Theme.textSecondary)
                .italic()
        }
    }

    private var userRequirements: some View {
        legalSection(title: "II. Requisitos del Usuario") {
            Text("Para utilizar la Aplicación, el usuario debe:")

            bulletList([
                "Ser mayor de 18 años o contar con la autorización de su padre, madre o tutor legal.",
                "Proporcionar información veraz, completa y actualizada durante el proceso de registro.",
                "Mantener la confidencialidad de sus credenciales de acceso (usuario y contraseña).",
                "Contar con un dispositivo compatible y conexión a internet."
            ])

            Text("El usuario es el único responsable de toda actividad que se realice desde su cuenta. En caso de detectar cualquier uso no autorizado, deberá notificarlo de inmediato a Hospital Real San José.")
        }
    }

    private var medicalDisclaimer: some View {
        legalSection(title: "III. Deslinde Médico") {
            VStack(alignment: .leading, spacing: Theme.spacingSmall) {
                HStack(spacing: Theme.spacingSmall) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundStyle(Theme.gold)
                    Text("Aviso Importante")
                        .font(.headline)
                        .foregroundStyle(Theme.navy)
                }

                Text("La Aplicación no proporciona diagnósticos médicos, tratamientos ni consultas de salud. La información contenida en la Aplicación es de carácter general e informativo y no debe interpretarse como asesoría médica profesional.")

                Text("En ningún caso la Aplicación sustituye:")
            }

            bulletList([
                "La consulta médica presencial con un profesional de la salud.",
                "El diagnóstico emitido por un médico calificado.",
                "El tratamiento prescrito por un especialista.",
                "La atención de emergencias médicas. En caso de emergencia, acuda directamente a nuestro servicio de urgencias o llame al número de emergencias correspondiente."
            ])

            Text("Hospital Real San José no será responsable por decisiones tomadas por el usuario con base en la información contenida en la Aplicación sin haber consultado previamente a un profesional de la salud.")
        }
    }

    private var appointmentTerms: some View {
        legalSection(title: "IV. Agendamiento de Citas") {
            Text("El agendamiento de citas a través de la Aplicación está sujeto a las siguientes condiciones:")

            bulletList([
                "Las citas están sujetas a disponibilidad del médico y del horario seleccionado.",
                "La confirmación de la cita se notificará al usuario a través de la Aplicación y/o por correo electrónico.",
                "El usuario deberá presentarse con al menos 15 minutos de anticipación a la hora programada.",
                "En caso de no poder asistir, el usuario deberá cancelar o reprogramar la cita con un mínimo de 4 horas de anticipación.",
                "Hospital Real San José se reserva el derecho de cancelar o reprogramar citas por causas de fuerza mayor, caso fortuito o razones operativas, notificando oportunamente al usuario.",
                "La solicitud de cita a través de la Aplicación no garantiza la atención inmediata ni genera una relación médico-paciente por sí misma."
            ])
        }
    }

    private var intellectualProperty: some View {
        legalSection(title: "V. Propiedad Intelectual") {
            Text("Todos los contenidos de la Aplicación, incluyendo de manera enunciativa pero no limitativa: textos, gráficos, logotipos, iconos, imágenes, archivos de audio y video, software, diseño, estructura de navegación, bases de datos y cualquier otro material, son propiedad exclusiva de Hospital Real San José o de sus licenciantes, y están protegidos por las leyes mexicanas e internacionales en materia de propiedad intelectual e industrial.")

            Text("Queda estrictamente prohibido:")

            bulletList([
                "Reproducir, distribuir, modificar o crear obras derivadas del contenido de la Aplicación sin autorización previa y por escrito.",
                "Utilizar la marca, nombre comercial, logotipos o cualquier signo distintivo de Hospital Real San José sin consentimiento expreso.",
                "Realizar ingeniería inversa, descompilar o desensamblar cualquier componente de la Aplicación."
            ])
        }
    }

    private var liabilityLimitations: some View {
        legalSection(title: "VI. Limitación de Responsabilidad") {
            Text("Hospital Real San José no será responsable por:")

            bulletList([
                "Interrupciones temporales en el servicio de la Aplicación por mantenimiento programado o no programado, fallas técnicas, actualizaciones o causas ajenas a su control.",
                "Daños directos o indirectos derivados del uso o la imposibilidad de uso de la Aplicación.",
                "La exactitud, integridad o actualización de la información proporcionada por terceros a través de la Aplicación.",
                "El acceso no autorizado a la cuenta del usuario derivado de la negligencia del mismo en el resguardo de sus credenciales.",
                "Fallas en la conexión a internet o en el dispositivo del usuario que impidan el correcto funcionamiento de la Aplicación."
            ])

            Text("La Aplicación se proporciona \"tal cual\" y \"según disponibilidad\", sin garantías de ningún tipo, ya sean expresas o implícitas.")
                .font(.callout)
                .foregroundStyle(Theme.textSecondary)
                .italic()
        }
    }

    private var serviceModifications: some View {
        legalSection(title: "VII. Modificaciones al Servicio y a los Términos") {
            Text("Hospital Real San José se reserva el derecho de:")

            bulletList([
                "Modificar, suspender o descontinuar, temporal o permanentemente, la Aplicación o cualquiera de sus funcionalidades, con o sin previo aviso.",
                "Actualizar los presentes Términos en cualquier momento. Las modificaciones entrarán en vigor a partir de su publicación en la Aplicación.",
                "Modificar las tarifas, horarios y servicios disponibles conforme a sus políticas internas."
            ])

            Text("El uso continuado de la Aplicación después de la publicación de cambios constituye la aceptación de los Términos modificados. Se recomienda revisar periódicamente este documento.")
        }
    }

    private var userObligations: some View {
        legalSection(title: "VIII. Obligaciones y Restricciones del Usuario") {
            Text("El usuario se compromete a:")

            bulletList([
                "Utilizar la Aplicación de manera lícita, conforme a la legislación mexicana vigente y a los presentes Términos.",
                "No utilizar la Aplicación para transmitir contenido ilegal, ofensivo, difamatorio o que vulnere derechos de terceros.",
                "No intentar acceder a áreas restringidas de la Aplicación, servidores o sistemas de Hospital Real San José.",
                "No utilizar mecanismos automatizados (bots, scrapers) para extraer información de la Aplicación.",
                "No suplantar la identidad de otra persona ni proporcionar información falsa."
            ])
        }
    }

    private var accountTermination: some View {
        legalSection(title: "IX. Suspensión y Cancelación de Cuenta") {
            Text("Hospital Real San José podrá suspender o cancelar la cuenta de un usuario, sin responsabilidad alguna, cuando:")

            bulletList([
                "El usuario incumpla cualquiera de los presentes Términos.",
                "Se detecte actividad sospechosa, fraudulenta o que ponga en riesgo la seguridad de la Aplicación.",
                "El usuario proporcione información falsa o engañosa.",
                "Lo requiera una autoridad competente mediante resolución fundada y motivada."
            ])

            Text("El usuario podrá cancelar su cuenta en cualquier momento desde la configuración de la Aplicación o solicitándolo al correo contacto@realsanjose.com.mx.")
        }
    }

    private var governingLaw: some View {
        legalSection(title: "X. Legislación Aplicable y Jurisdicción") {
            Text("Los presentes Términos se rigen e interpretan conforme a las leyes vigentes de los Estados Unidos Mexicanos.")

            Text("Para la resolución de cualquier controversia derivada del uso de la Aplicación o de la interpretación de estos Términos, las partes se someten expresamente a la jurisdicción de los tribunales competentes de la ciudad de Zapopan, Jalisco, México, renunciando a cualquier otro fuero que por razón de su domicilio presente o futuro pudiera corresponderles.")
        }
    }

    private var contact: some View {
        legalSection(title: "XI. Contacto") {
            Text("Para cualquier duda, comentario o aclaración respecto a los presentes Términos y Condiciones, puede contactarnos a través de:")

            VStack(alignment: .leading, spacing: Theme.spacingSmall) {
                contactRow(icon: "building.2.fill", text: "Hospital Real San José")
                contactRow(icon: "envelope.fill", text: "contacto@realsanjose.com.mx")
                contactRow(icon: "phone.fill", text: "(33) 3669-0700")
                contactRow(icon: "globe", text: "www.realsanjose.com.mx")
                contactRow(icon: "mappin.and.ellipse", text: "Av. Lázaro Cárdenas 4149, Col. Jardines de San Ignacio, Zapopan, Jalisco, C.P. 45040")
                contactRow(icon: "mappin.and.ellipse", text: "Av. Central No. 911, Col. Valle Real, Zapopan, Jalisco, C.P. 45136")
            }
            .padding(Theme.spacingMedium)
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusMedium))
        }
    }

    private var footer: some View {
        VStack(alignment: .leading, spacing: Theme.spacingSmall) {
            Divider()
            Text("Al utilizar la Aplicación de Hospital Real San José, usted manifiesta haber leído, comprendido y aceptado los presentes Términos y Condiciones en su totalidad.")
                .font(.caption)
                .foregroundStyle(Theme.textSecondary)
            Text("Fecha de emisión: 29 de marzo de 2026")
                .font(.caption)
                .foregroundStyle(Theme.textSecondary)
        }
    }

    // MARK: - Helpers

    private func legalSection<Content: View>(
        title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: Theme.spacingSmall) {
            Text(title)
                .font(.headline)
                .foregroundStyle(Theme.navy)

            VStack(alignment: .leading, spacing: Theme.spacingSmall) {
                content()
            }
            .font(.body)
            .foregroundStyle(Theme.textSecondary)
        }
    }

    private func bulletList(_ items: [String]) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            ForEach(items, id: \.self) { item in
                HStack(alignment: .top, spacing: Theme.spacingSmall) {
                    Text("\u{2022}")
                        .foregroundStyle(Theme.green)
                    Text(item)
                }
            }
        }
        .padding(.leading, Theme.spacingSmall)
    }

    private func contactRow(icon: String, text: String) -> some View {
        HStack(alignment: .top, spacing: Theme.spacingSmall) {
            Image(systemName: icon)
                .foregroundStyle(Theme.green)
                .frame(width: 20)
            Text(text)
                .font(.subheadline)
                .foregroundStyle(Theme.textSecondary)
        }
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        TermsConditionsView()
    }
}
