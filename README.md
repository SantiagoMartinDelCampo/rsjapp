# Hospital Real San José — App iOS

> Aplicación móvil para pacientes del Hospital Real San José, Guadalajara, Jalisco.

## Descripción

App nativa iOS desarrollada en SwiftUI que permite a los pacientes del hospital consultar información completa sobre servicios médicos, directorio de doctores, precios, seguimiento de su expediente clínico y gestión de citas.

Diseñada para ser accesible para todas las edades — desde jóvenes hasta adultos mayores — con una interfaz minimalista, tipografía clara y áreas de toque amplias (44pt+).

## Requisitos

- iOS 17.0+
- Xcode 16.0+
- Swift 5.9+

## Instalación

1. Clonar el repositorio
2. Abrir `Hospital-app.xcodeproj` en Xcode
3. Seleccionar simulador o dispositivo
4. Cmd+R para compilar y ejecutar

## Arquitectura

### Patrón: MVVM (Model-View-ViewModel)

```
Hospital-app/
├── App/                    # Entry point (@main)
│   └── HospitalApp.swift
├── Models/                 # Estructuras de datos
│   ├── Doctor.swift
│   ├── HospitalService.swift
│   ├── Insurer.swift
│   ├── Appointment.swift
│   ├── PatientRecord.swift
│   ├── PriceItem.swift
│   └── HospitalLocation.swift
├── ViewModels/             # Lógica de presentación
│   ├── HomeViewModel.swift
│   ├── DirectoryViewModel.swift
│   ├── ServicesViewModel.swift
│   ├── PatientViewModel.swift
│   └── AppointmentViewModel.swift
├── Views/                  # Interfaz de usuario
│   ├── MainTabView.swift
│   ├── Home/
│   ├── Directory/
│   ├── Services/
│   ├── Patient/
│   ├── More/
│   └── Components/
├── Services/               # Capa de datos y seguridad
│   ├── HospitalDataService.swift
│   ├── SecurityManager.swift
│   ├── KeychainService.swift
│   ├── BackupManager.swift
│   └── PersistenceManager.swift
├── Theme/
│   └── Theme.swift
├── Extensions/
│   └── Color+Hospital.swift
└── Resources/
    └── Assets.xcassets
```

### Flujo de datos

```
Vista (SwiftUI View)
  ↕ @StateObject / @EnvironmentObject
ViewModel (ObservableObject)
  ↕ métodos / @Published
HospitalDataService (fuente de verdad)
  ↕ encriptación AES-256-GCM
PersistenceManager → archivos locales encriptados
BackupManager → backups automáticos cada hora
```

## Módulos

### 1. Inicio (HomeView)
- Dashboard con estadísticas del hospital
- Próximas citas del paciente
- Acceso rápido a funciones principales
- Banner de emergencias 24/7 con llamada directa

### 2. Directorio Médico (DirectoryView)
- 12 doctores reales del hospital
- Búsqueda por nombre y especialidad
- Filtros por especialidad y sede
- Vista de detalle con información completa del doctor
- Botón de agendar cita y llamar al hospital

### 3. Servicios (ServicesView)
- 12 departamentos médicos con descripción y rangos de precio
- Filtros por categoría
- Vista de detalle por servicio
- Lista completa de precios (PriceListView) con ~24 items agrupados por categoría

### 4. Mi Salud (PatientProgressView)
- Expediente clínico del paciente
- Barra de progreso de hospitalización (Ingreso → Alta)
- Timeline de actualizaciones médicas (signos vitales, procedimientos, medicamentos, notas, alta)
- Filtrado por tipo de actualización
- Fechas relativas en español

### 5. Mis Citas (AppointmentListView)
- Lista de citas próximas e historial
- Formulario completo de agendamiento:
  - Datos personales (nombre, email, teléfono)
  - Selección de sede y especialidad
  - Calendario visual para fecha
  - Notas opcionales
- Generación automática de folio (RSJ-timestamp)
- Confirmación con número de folio

### 6. Más (MoreView)
- **Sedes**: Mapa interactivo (MapKit) con ambas ubicaciones, direcciones, servicios disponibles
- **Aseguradoras**: 12 aseguradoras agrupadas por nivel (Básico/Intermedio/Premium), filtro por sede
- **Lista de precios**: acceso directo
- **Contacto**: teléfono, email y web con enlaces directos (tel:, mailto:, https:)
- **Legal**: avisos de privacidad y términos

## Seguridad y Datos

### Encriptación
- **Algoritmo**: AES-256-GCM via Apple CryptoKit
- **Clave**: SymmetricKey de 256 bits almacenada en Keychain del dispositivo
- **Alcance**: todos los datos de paciente y citas se encriptan en reposo
- **Keychain**: `kSecAttrAccessibleWhenUnlockedThisDeviceOnly` — datos solo accesibles cuando el dispositivo está desbloqueado y nunca migran a otro dispositivo

### Persistencia
- Datos encriptados almacenados en el directorio de documentos de la app (sandbox de iOS)
- Archivos `.enc` — no legibles sin la clave del Keychain
- `PersistenceManager` maneja lectura/escritura con fallback a datos mock

### Backup automático
- `BackupManager` ejecuta backups cada 60 minutos
- Máximo 5 backups almacenados (rotación automática)
- Cada backup es un archivo encriptado con timestamp
- Restauración desde el backup más reciente disponible

### Keychain
- `KeychainService` wrappea la API de Security framework
- Almacena la clave de encriptación AES
- Nivel de protección: `kSecAttrAccessibleWhenUnlockedThisDeviceOnly`

## Base de Datos / Backend

### Estado actual: Datos locales con mock data
La app opera con datos embebidos (mock data) que representan información real del hospital:
- **12 doctores** con especialidades, cédulas y descripciones reales
- **12 aseguradoras** con niveles y cobertura por sede
- **12 servicios** con rangos de precio en MXN
- **24 items** en catálogo de precios
- **2 sedes** con coordenadas reales (Lázaro Cárdenas y Valle Real)

### Persistencia local
Los datos mutables (citas, expediente) se persisten localmente con encriptación AES-256-GCM. Los datos estáticos (doctores, servicios, aseguradoras) se cargan desde código.

### Preparado para backend
La arquitectura está diseñada para conectarse a un API REST:
- `HospitalDataService` actúa como capa de abstracción — se puede reemplazar la carga de datos local por llamadas HTTP sin modificar las vistas
- Los modelos conforman `Codable` para serialización JSON directa
- Los folios de citas usan formato `RSJ-{timestamp}` compatible con el backend existente (Node.js/Express)

### API del hospital existente (backend web)
El hospital cuenta con un backend Express.js con estos endpoints listos:

| Método | Ruta | Descripción |
|--------|------|-------------|
| GET | `/api/directorio` | Doctores con filtros |
| GET | `/api/directorio/:id` | Doctor individual |
| GET | `/api/directorio/especialidades` | Lista de especialidades |
| GET | `/api/aseguradoras` | Aseguradoras |
| POST | `/api/contacto` | Formulario de contacto |
| POST | `/api/citas` | Solicitud de cita |
| GET | `/api/health` | Health check |

## Datos del Hospital

- **Nombre**: Hospital Real San José
- **Teléfono**: (33) 3669-0700
- **Email**: contacto@realsanjose.com.mx
- **COFEPRIS**: 133301201A2898

### Sedes
| Sede | Dirección |
|------|-----------|
| Lázaro Cárdenas | Av. Lázaro Cárdenas 4149, Jardines de San Ignacio, C.P. 45040, Zapopan |
| Valle Real | Av. Central No. 911, Col. Residencial Poniente, C.P. 45136, Zapopan |

## Diseño

### Paleta de colores
| Color | Hex | Uso |
|-------|-----|-----|
| Navy | `#0a2540` | Color primario, headers, tabs |
| Green | `#1a7a5c` | Acento, botones de acción, iconos |
| Gold | `#c4a35a` | Precios, badges premium |

### Accesibilidad
- Áreas de toque mínimas de 44pt (Apple HIG)
- Dynamic Type — el texto se adapta al tamaño configurado por el usuario
- Labels de VoiceOver en todos los elementos interactivos
- Contraste alto entre texto y fondo
- Interfaz completa en español (es_MX)

## Tecnologías

| Tecnología | Uso |
|------------|-----|
| SwiftUI | Framework de UI |
| CryptoKit | Encriptación AES-256-GCM |
| MapKit | Mapas de sedes |
| Security | Keychain API |
| Foundation | Persistencia, networking |

## Versión

- **Versión**: 1.0.0
- **Build**: 1
- **Target**: iOS 17.0+
- **Swift**: 5.9

## Licencia

Propiedad de Hospital Real San José. Todos los derechos reservados.
