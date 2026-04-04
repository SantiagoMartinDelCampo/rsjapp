import SwiftUI

struct PrivacyNoticeView: View {

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Theme.spacingLarge) {
                header
                responsibleParty
                collectedData
                purposes
                dataProtection
                arcoRights
                dataSharing
                cookiesAndAnalytics
                changes
                contact
                footer
            }
            .padding(.horizontal, Theme.spacingMedium)
            .padding(.vertical, Theme.spacingLarge)
        }
        .navigationTitle("Aviso de Privacidad")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Header

    private var header: some View {
        VStack(alignment: .leading, spacing: Theme.spacingSmall) {
            Text("Aviso de Privacidad Integral")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(Theme.navy)

            Text("Última actualización: 29 de marzo de 2026")
                .font(.caption)
                .foregroundStyle(Theme.textSecondary)

            Text("El presente Aviso de Privacidad se emite en cumplimiento de la Ley Federal de Protección de Datos Personales en Posesión de los Particulares (LFPDPPP), su Reglamento y los Lineamientos del Aviso de Privacidad publicados en el Diario Oficial de la Federación.")
                .font(.body)
                .foregroundStyle(Theme.textSecondary)
        }
    }

    // MARK: - Sections

    private var responsibleParty: some View {
        legalSection(title: "I. Identidad y Domicilio del Responsable") {
            Text("Hospital Real San José, con domicilio en Av. Lázaro Cárdenas 4149, Col. Jardines de San Ignacio, Zapopan, Jalisco, C.P. 45040, México, es el responsable del tratamiento de sus datos personales.")
            Text("Contamos además con una segunda sede ubicada en Av. Central No. 911, Col. Valle Real, Zapopan, Jalisco, C.P. 45136.")
            Text("Registro sanitario COFEPRIS: 133301201A2898.")
        }
    }

    private var collectedData: some View {
        legalSection(title: "II. Datos Personales Recabados") {
            Text("Para las finalidades descritas en este Aviso, podemos recabar las siguientes categorías de datos personales:")

            bulletList([
                "Datos de identificación: nombre completo, fecha de nacimiento, género, fotografía, CURP, RFC.",
                "Datos de contacto: domicilio, número telefónico, correo electrónico.",
                "Datos de salud (sensibles): historial clínico, diagnósticos, tratamientos, resultados de estudios de laboratorio e imagen, alergias, antecedentes médicos, recetas y notas de evolución.",
                "Datos del expediente de citas: fecha, hora, especialidad, médico tratante, motivo de consulta, historial de citas previas.",
                "Datos de facturación: datos fiscales, información de aseguradora y póliza.",
                "Datos de uso de la aplicación: dirección IP, tipo de dispositivo, sistema operativo, identificadores únicos del dispositivo y registros de actividad dentro de la app."
            ])

            Text("Los datos de salud son considerados datos personales sensibles conforme al artículo 3, fracción VI de la LFPDPPP. Su tratamiento requiere su consentimiento expreso, el cual se recaba al momento de su registro en la aplicación y al aceptar el presente Aviso de Privacidad.")
                .font(.callout)
                .foregroundStyle(Theme.textSecondary)
                .italic()
        }
    }

    private var purposes: some View {
        legalSection(title: "III. Finalidades del Tratamiento") {
            Text("Sus datos personales serán utilizados para las siguientes finalidades primarias, necesarias para la prestación de nuestros servicios:")

            bulletList([
                "Gestión y agendamiento de citas médicas.",
                "Creación y mantenimiento de su expediente clínico electrónico conforme a la NOM-004-SSA3-2012.",
                "Prestación de servicios de atención médica, diagnóstico y tratamiento.",
                "Comunicación de resultados de estudios clínicos y de laboratorio.",
                "Envío de recordatorios de citas, tratamientos y seguimientos médicos.",
                "Facturación y gestión de cobros y pagos.",
                "Tramitación de servicios con aseguradoras."
            ])

            Text("Adicionalmente, utilizaremos sus datos para las siguientes finalidades secundarias:")

            bulletList([
                "Envío de comunicaciones informativas sobre servicios, promociones y programas de salud del hospital.",
                "Elaboración de estadísticas y análisis internos para la mejora de nuestros servicios.",
                "Realización de encuestas de satisfacción."
            ])

            Text("Si usted no desea que sus datos sean tratados para las finalidades secundarias, puede manifestarlo enviando un correo a contacto@realsanjose.com.mx con el asunto \"Finalidades Secundarias\".")
                .font(.callout)
                .foregroundStyle(Theme.textSecondary)
        }
    }

    private var dataProtection: some View {
        legalSection(title: "IV. Medidas de Seguridad") {
            Text("Hospital Real San José implementa medidas de seguridad administrativas, técnicas y físicas para proteger sus datos personales contra daño, pérdida, alteración, destrucción, uso, acceso o tratamiento no autorizado, incluyendo:")

            bulletList([
                "Cifrado de datos en tránsito mediante protocolos TLS/SSL.",
                "Cifrado de datos en reposo en nuestros servidores y bases de datos.",
                "Control de acceso basado en roles con autenticación multifactor para el personal autorizado.",
                "Almacenamiento seguro en servidores ubicados en centros de datos certificados.",
                "Respaldos periódicos cifrados de la información.",
                "Capacitación continua al personal en materia de protección de datos personales.",
                "Auditorías periódicas de seguridad de la información."
            ])
        }
    }

    private var arcoRights: some View {
        legalSection(title: "V. Derechos ARCO") {
            Text("Usted tiene derecho a conocer qué datos personales tenemos, para qué los utilizamos y las condiciones de su uso (Acceso). Asimismo, es su derecho solicitar la corrección de su información personal si está desactualizada, es inexacta o se encuentra incompleta (Rectificación); que la eliminemos de nuestros registros o bases de datos cuando considere que no está siendo utilizada adecuadamente (Cancelación); así como oponerse al uso de sus datos para fines específicos (Oposición). Estos derechos se conocen como derechos ARCO.")

            Text("Para ejercer cualquiera de los derechos ARCO, usted deberá presentar una solicitud que contenga:")

            bulletList([
                "Nombre completo del titular y correo electrónico o domicilio para comunicar la respuesta.",
                "Documentos que acrediten su identidad o, en su caso, la representación legal del titular.",
                "Descripción clara y precisa de los datos personales respecto de los cuales busca ejercer alguno de los derechos ARCO.",
                "Cualquier elemento o documento que facilite la localización de los datos personales.",
                "En caso de solicitudes de rectificación, las modificaciones a realizarse y la documentación que sustente la petición."
            ])

            Text("La solicitud puede enviarse por correo electrónico a contacto@realsanjose.com.mx con el asunto \"Derechos ARCO\" o entregarse por escrito en cualquiera de nuestras sedes.")

            Text("Hospital Real San José dará respuesta a su solicitud en un plazo máximo de 20 días hábiles contados a partir de la recepción de la misma. Si la solicitud resulta procedente, se hará efectiva dentro de los 15 días hábiles siguientes a la comunicación de la respuesta.")
                .font(.callout)
                .foregroundStyle(Theme.textSecondary)
        }
    }

    private var dataSharing: some View {
        legalSection(title: "VI. Transferencias de Datos") {
            Text("Hospital Real San José podrá transferir sus datos personales a los siguientes terceros, sin requerir su consentimiento, conforme al artículo 37 de la LFPDPPP:")

            bulletList([
                "Autoridades sanitarias competentes, cuando medie una obligación legal.",
                "Autoridades judiciales o administrativas, en cumplimiento de resoluciones o mandamientos fundados y motivados."
            ])

            Text("Adicionalmente, con su consentimiento, sus datos podrán ser compartidos con:")

            bulletList([
                "Aseguradoras, para la gestión de coberturas y reembolsos de servicios médicos.",
                "Laboratorios y centros de imagen asociados, para la realización de estudios complementarios.",
                "Médicos y especialistas referidos, para la continuidad de su atención médica."
            ])

            Text("No vendemos, comercializamos ni cedemos sus datos personales a terceros para fines de mercadotecnia o publicidad.")
                .font(.callout)
                .foregroundStyle(Theme.textSecondary)
                .italic()
        }
    }

    private var cookiesAndAnalytics: some View {
        legalSection(title: "VII. Uso de Tecnologías de Rastreo") {
            Text("La aplicación móvil de Hospital Real San José puede utilizar tecnologías de rastreo como identificadores de dispositivo y herramientas de analítica para recopilar información sobre el uso de la aplicación, incluyendo páginas visitadas, tiempo de permanencia y funcionalidades utilizadas.")

            Text("Esta información se utiliza exclusivamente para mejorar la experiencia del usuario, identificar problemas técnicos y optimizar el rendimiento de la aplicación. Usted puede desactivar la recopilación de datos analíticos desde la configuración de su dispositivo.")
        }
    }

    private var changes: some View {
        legalSection(title: "VIII. Modificaciones al Aviso de Privacidad") {
            Text("Hospital Real San José se reserva el derecho de modificar el presente Aviso de Privacidad en cualquier momento para cumplir con novedades legislativas, políticas internas o nuevos requerimientos para la prestación de nuestros servicios.")

            Text("Cualquier modificación será notificada a través de la propia aplicación móvil mediante una notificación al usuario, así como publicada en nuestro sitio web www.realsanjose.com.mx. Le recomendamos revisar periódicamente este documento para estar informado sobre cómo protegemos sus datos.")
        }
    }

    private var contact: some View {
        legalSection(title: "IX. Contacto") {
            Text("Si tiene alguna duda o comentario respecto al presente Aviso de Privacidad o sobre el tratamiento de sus datos personales, puede contactarnos a través de:")

            VStack(alignment: .leading, spacing: Theme.spacingSmall) {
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
            Text("Al utilizar la aplicación de Hospital Real San José y proporcionar sus datos personales, usted manifiesta su consentimiento para el tratamiento de los mismos conforme a lo establecido en el presente Aviso de Privacidad.")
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
        PrivacyNoticeView()
    }
}
