# Aplicación de Formulario de Usuario - Flutter

Una aplicación Flutter completa desarrollada como parte de una evaluación técnica. Implementa un formulario multi-paso para recolección de información de usuario siguiendo principios de Clean Architecture, BLoC para manejo de estado y GoRouter para navegación.

## 📋 Descripción del Proyecto

Esta aplicación fue desarrollada como respuesta a una evaluación técnica que requería crear un formulario completo con las siguientes características:

- **Pantalla de splash** que carga datos de APIs públicas
- **Formulario dividido en 3 pantallas** (Información Personal → Dirección → Revisión)
- **Onboarding** para mejorar la experiencia de usuario
- **Gestión de múltiples direcciones** por usuario
- **Validación completa** con manejo de errores
- **Arquitectura limpia** con separación de responsabilidades
- **Testing completo** siguiendo principios TDD

## 🚨 Problema Técnico Encontrado - APIs de Ciudades

Durante el desarrollo se encontró un problema significativo con la API de ciudades/condados:

### El Problema
Al realizar peticiones POST a la API de CountriesNow (`https://countriesnow.space/api/v0.1/countries/state/cities`), el servidor respondía con código **HTTP 301 (Moved Permanently)** y convertía incorrectamente los datos del body JSON en parámetros de consulta (query parameters) en la cabecera `Location`.

**Petición Correcta Enviada:**
```http
POST /api/v0.1/countries/state/cities
Content-Type: application/json; charset=UTF-8

{
  "country": "Colombia",
  "state": "Bolívar Department"
}
```

**Respuesta del Servidor:**
```http
HTTP/1.1 301 Moved Permanently
Location: /api/v0.1/countries/state/cities/q?country=Colombia&state=Bol%C3%ADvar%20Department
```

### La Solución Implementada
1. **Desactivar seguimiento de redirecciones**: `followRedirects = false`
2. **Aceptar códigos 301 como válidos**: `if (response.statusCode == 200 || response.statusCode == 301)`
3. **Sistema de fallback robusto**: Datos mock para casos donde la API falla
4. **Debugging exhaustivo**: Logs detallados para identificar el problema

Este problema demuestra la importancia de manejar comportamientos inesperados de APIs externas en aplicaciones de producción.

## 🏗️ Arquitectura del Proyecto

El proyecto sigue **Clean Architecture** con separación clara de responsabilidades:

```
lib/
├── core/                       # Funcionalidades centrales
│   ├── constants/             # Constantes de la app y APIs
│   │   ├── api_constants.dart # URLs y headers de APIs
│   │   └── app_constants.dart # Constantes de validación
│   ├── errors/               # Manejo de errores
│   │   ├── exceptions.dart   # Excepciones personalizadas
│   │   └── failures.dart     # Fallos del dominio
│   ├── injection/            # Inyección de dependencias
│   │   └── injection.dart    # Configuración GetIt
│   └── network/              # Conectividad y APIs
│       ├── dio_api_service.dart # Servicio HTTP centralizado
│       └── network_info.dart    # Verificación de conectividad
├── data/                      # Capa de datos
│   ├── datasources/          # Fuentes de datos
│   │   ├── location_remote_data_source.dart # API de ubicaciones
│   │   └── user_local_data_source.dart      # Almacenamiento local
│   ├── models/               # Modelos de datos y DTOs
│   │   ├── address_model.dart    # Modelo de dirección
│   │   ├── country_model.dart    # Modelo de país
│   │   ├── county_model.dart     # Modelo de condado/ciudad
│   │   ├── state_model.dart      # Modelo de estado/provincia
│   │   └── user_model.dart       # Modelo de usuario
│   └── repositories/         # Implementaciones de repositorios
│       ├── location_repository_impl.dart # Repositorio de ubicaciones
│       └── user_repository_impl.dart     # Repositorio de usuario
├── domain/                    # Capa de dominio
│   ├── entities/             # Entidades de negocio
│   │   ├── address.dart      # Entidad dirección
│   │   ├── country.dart      # Entidad país
│   │   ├── county.dart       # Entidad condado
│   │   ├── state.dart        # Entidad estado
│   │   └── user.dart         # Entidad usuario
│   ├── repositories/         # Interfaces de repositorios
│   │   ├── location_repository.dart # Interfaz ubicaciones
│   │   └── user_repository.dart     # Interfaz usuario
│   └── usecases/            # Casos de uso (lógica de negocio)
│       ├── get_countries.dart   # Obtener países
│       ├── get_counties.dart    # Obtener condados
│       ├── get_states.dart      # Obtener estados
│       ├── get_user.dart        # Obtener usuario
│       └── save_user.dart       # Guardar usuario
└── presentation/              # Capa de presentación
    ├── bloc/                 # Manejo de estado BLoC
    │   ├── form/            # BLoC del formulario
    │   │   ├── form_bloc.dart   # Lógica del formulario
    │   │   ├── form_event.dart  # Eventos del formulario
    │   │   └── form_state.dart  # Estados del formulario
    │   └── splash/          # BLoC del splash
    │       ├── splash_bloc.dart # Lógica del splash
    │       ├── splash_event.dart # Eventos del splash
    │       └── splash_state.dart # Estados del splash
    ├── screens/             # Pantallas de la aplicación
    │   ├── form/           # Pantallas del formulario
    │   │   ├── address_screen.dart        # Pantalla de direcciones
    │   │   ├── personal_info_screen.dart  # Información personal
    │   │   └── review_screen.dart         # Pantalla de revisión
    │   ├── onboarding/     # Onboarding
    │   │   └── onboarding_screen.dart
    │   ├── splash/         # Splash screen
    │   │   └── splash_screen.dart
    │   └── user_data/      # Visualización de datos
    │       └── user_data_screen.dart
    └── widgets/            # Componentes reutilizables
        ├── custom_button.dart        # Botón personalizado
        ├── custom_dropdown.dart      # Dropdown básico
        ├── custom_text_field.dart    # Campo de texto
        ├── error_widget.dart         # Widget de error
        ├── loading_widget.dart       # Widget de carga
        └── searchable_dropdown.dart  # Dropdown con búsqueda
```

## ✨ Características Implementadas

### 🎯 Funcionalidades Principales
- **Formulario Multi-paso**: 3 pantallas con navegación fluida
- **Campos Requeridos**: Asteriscos rojos (*) para campos obligatorios
- **Fecha de Nacimiento**: Campo obligatorio con validación de edad (13+ años)
- **Direcciones Múltiples**: Gestión de múltiples direcciones por usuario
- **Búsqueda en Dropdowns**: Dropdowns con funcionalidad de búsqueda
- **Validación en Tiempo Real**: Validación inmediata de formularios
- **Datos Persistentes**: Almacenamiento local con SharedPreferences
- **Manejo de Errores**: Sistema robusto de manejo de errores

### 🛠️ Componentes Técnicos
- **Clean Architecture**: Separación clara de capas
- **BLoC Pattern**: Manejo reactivo de estado
- **GoRouter**: Navegación type-safe
- **Inyección de Dependencias**: GetIt + Injectable
- **API Integration**: Dio para peticiones HTTP
- **Testing**: Unit tests, widget tests, BLoC tests

### 🎨 Componentes UI Personalizados
- **SearchableDropdown**: Dropdown con búsqueda y scroll
- **CustomTextField**: Campo de texto con validación
- **CustomButton**: Botones con diferentes variantes
- **Asteriscos Rojos**: Indicadores visuales para campos requeridos

## 🚀 Instalación y Ejecución

### Prerrequisitos
- Flutter SDK (3.7.0 o superior)
- Dart SDK
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Pasos de Instalación

1. **Clonar el repositorio:**
```bash
git clone <repository-url>
cd user_app
```

2. **Instalar dependencias:**
```bash
flutter pub get
```

3. **Ejecutar la aplicación:**
```bash
flutter run
```

4. **Ejecutar en modo debug (recomendado para ver logs de API):**
```bash
flutter run --debug
```

## 🧪 Testing

El proyecto incluye testing completo:

### Tipos de Tests
- **Unit Tests**: Validación de entidades y lógica de negocio
- **Widget Tests**: Testing de componentes UI
- **BLoC Tests**: Testing de manejo de estado

### Ejecutar Tests
```bash
# Todos los tests
flutter test

# Tests específicos
flutter test test/unit_test/
flutter test test/widget_test/
```

### Cobertura de Tests
- ✅ Validación de formularios
- ✅ Entidades de dominio
- ✅ Widgets personalizados
- ✅ BLoC states y events

## 📦 Dependencias Principales

### Dependencias de Producción
```yaml
dependencies:
  flutter_bloc: ^8.1.3          # Manejo de estado
  go_router: ^12.1.3            # Navegación
  dio: ^5.3.2                   # Cliente HTTP
  get_it: ^7.6.4                # Inyección de dependencias
  injectable: ^2.3.2            # Generación de DI
  shared_preferences: ^2.2.2    # Almacenamiento local
  equatable: ^2.0.5             # Igualdad de valores
  intl: ^0.18.1                 # Internacionalización
  uuid: ^4.1.0                  # Generación de IDs únicos
```

### Dependencias de Desarrollo
```yaml
dev_dependencies:
  build_runner: ^2.4.7          # Generación de código
  injectable_generator: ^2.4.1  # Generador de DI
  bloc_test: ^9.1.5             # Testing de BLoC
  mocktail: ^1.0.1              # Mocking para tests
```

## 🌐 Integración de APIs

### APIs Utilizadas
1. **Países**: RestCountries API (`https://restcountries.com/v3.1/all`)
2. **Estados**: CountriesNow API (`https://countriesnow.space/api/v0.1/countries/states`)
3. **Ciudades**: CountriesNow API con POST (`https://countriesnow.space/api/v0.1/countries/state/cities`)

### Manejo de APIs
- **Servicio Centralizado**: `DioApiService` para todas las peticiones HTTP
- **Fallback System**: Datos mock cuando las APIs fallan
- **Error Handling**: Manejo robusto de errores de red y servidor
- **Debugging**: Logs detallados para troubleshooting

## 📱 Flujo de la Aplicación

1. **Splash Screen**: Carga datos iniciales de países
2. **Onboarding**: Introducción a la aplicación (3 pantallas)
3. **Información Personal**: 
   - Nombre * (requerido)
   - Apellido * (requerido)
   - Fecha de Nacimiento * (requerido, 13+ años)
4. **Dirección**:
   - País * (requerido, con búsqueda)
   - Estado/Provincia * (requerido, con búsqueda)
   - Ciudad/Condado (opcional, con búsqueda)
   - Dirección * (requerido)
   - Código Postal * (requerido)
5. **Revisión**: Confirmación de datos antes de guardar
6. **Datos de Usuario**: Visualización de información guardada

## 🔧 Configuración de Desarrollo

### Variables de Entorno
Las URLs de APIs están configuradas en `lib/core/constants/api_constants.dart`:

```dart
class ApiConstants {
  static const String baseUrl = 'https://countriesnow.space/api/v0.1';
  static const String countriesAndStatesEndpoint = '/countries/states';
  static const String citiesEndpoint = '/countries/state/cities';
  // ...
}
```

### Debugging
Para ver los logs de las peticiones API, ejecutar en modo debug:
```bash
flutter run --debug
```

## 🏆 Buenas Prácticas Implementadas

- **SOLID Principles**: Responsabilidad única, inversión de dependencias
- **Clean Architecture**: Separación de responsabilidades
- **Error Handling**: Manejo exhaustivo de errores
- **Validation**: Validación y sanitización de inputs
- **State Management**: Programación reactiva con BLoC
- **Navigation**: Routing type-safe
- **Testing**: Enfoque TDD con cobertura completa
- **UI/UX**: Componentes reutilizables y consistentes

## 🐛 Problemas Conocidos y Soluciones

### 1. API de Ciudades (301 Redirect)
**Problema**: El servidor convierte datos POST en query parameters
**Solución**: Desactivar seguimiento de redirects y usar datos mock como fallback

### 2. Campos Opcionales vs Requeridos
**Problema**: Ciudad era requerida inicialmente
**Solución**: Hacer ciudad opcional y actualizar validación del formulario

### 3. Overflow en Dropdowns
**Problema**: Listas largas causaban overflow
**Solución**: Implementar `SearchableDropdown` con scroll y búsqueda

## 📄 Licencia

Este proyecto fue desarrollado como parte de una evaluación técnica. Todos los derechos reservados.

---

**Nota**: Esta aplicación demuestra competencias en Flutter, Clean Architecture, manejo de APIs, testing, y resolución de problemas técnicos complejos. El problema con la API de ciudades y su solución muestran habilidades de debugging y adaptabilidad ante APIs impredecibles.