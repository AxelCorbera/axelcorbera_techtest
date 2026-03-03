# Pokédex – Technical Test de Axel Corbera

Aplicación Flutter completa de Pokédex para prueba Tecnica.
Consume la API pública [PokéAPI](https://pokeapi.co/).
Fue construida con **Clean Architecture**, **Riverpod** (con generación de código), **Freezed** y **Dio**.

---

## Funcionalidades

| Pantalla | Descripción |
|---|---|
| **Splash** | Pokéball animada, avanza automáticamente después de 2,5 s |
| **Onboarding** | Carrusel de 2 diapositivas; pre-carga la lista de Pokémon en segundo plano para que Home abra al instante |
| **Pokédex** | Grilla con scroll infinito (20 ítems/página), pull-to-refresh, búsqueda en tiempo real, bottom sheet para filtrar por tipo |
| **Detalle** | Sprite con animación Hero, barras de stats animadas, toggle de favorito |
| **Favoritos** | Lista persistida (SharedPreferences), pantalla de estado vacío |
| **Regiones** | Pantalla placeholder "Próximamente" |
| **Perfil** | (Relleno) Tarjeta de entrenador con contadores de capturados/favoritos, toggle de idioma (ES,EN) |

Detalles adicionales:
- **Spinner de Pokéball** animado y personalizado (CustomPainter)
- Tarjetas de carga con efecto **shimmer skeleton**
- **Transiciones Hero** entre lista y detalle
- Diseño con sistema de colores por tipo (18 tipos de Pokémon)
- **Internacionalizado** – Español e Inglés (`flutter_localizations` + archivos ARB)
- **Native Splash y Launcher Icons** para reemplazar el flutter icon que viene por defecto

---

## Stack tecnológico

| Responsabilidad | Paquete utilizado |
|---|---|
| Manejo de estado | `flutter_riverpod` + `riverpod_annotation` |
| Modelos inmutables | `freezed` + `freezed_annotation` |
| HTTP | `dio` con interceptores de logging y errores |
| Navegación | `go_router` |
| Caché de imágenes | `cached_network_image` |
| Shimmer de carga | `shimmer` |
| Persistencia | `shared_preferences` |
| i18n | `intl` + SDK `flutter_localizations` |
| Generación de código | `build_runner`, `json_serializable`, `riverpod_generator` |
| Tests | `flutter_test`, `mockito` |

---

## Arquitectura

El proyecto sigue **Clean Architecture** con tres capas bien definidas:

```
lib/
├── core/                    
│   ├── constants/           # Endpoints de la API, constantes globales
│   ├── errors/              # Failures (dominio) + Exceptions (datos)
│   ├── network/             # Factory del cliente Dio con interceptores
│   ├── theme/               # Colores Material 3, estilos de texto, ThemeData
|   └── widgets/             # Widgets genéricos compartidos
│
├── features/pokemon/
│   ├── domain/              
│   │   ├── entities/        # Objetos de valor con Freezed
│   │   ├── repositories/    # Interfaces abstractas (el contrato)
│   │   └── usecases/        # Casos de uso de responsabilidad única
│   │
│   ├── data/                
│   │   ├── models/          # Modelos JSON con Freezed + json_serializable
│   │   ├── datasources/     # Fuente de datos remota
│   │   └── repositories/    # Implementación concreta del repositorio
│   │
│   └── presentation/        
│       ├── providers/       # Providers Riverpod
│       └── screens/         # Splash, Onboarding, Home, Pokédex, Detalle, Favoritos, Regiones, Perfil
│           └── widgets/     # Widgets reutilizables de cada pantalla
│
├── router/                  # Configuración de GoRouter
├── l10n/                    # Archivos ARB
├── app.dart                 # Raíz MaterialApp.router
└── main.dart                # Punto de entrada
```

## Cómo ejecutar

### Requisitos previos

- Flutter SDK **≥ 3.8.1** (`flutter --version`)
- Dart SDK **≥ 3.5** (incluido con Flutter)
- Conexión a internet (la app consume `https://pokeapi.co/api/v2/`)

### Descarga el proyecto

```bash
# Cloná el proyecto con el siguiente comando
git clone https://github.com/AxelCorbera/axelcorbera_techtest.git
```

### Ejecutar

```bash
# 1. Instalar dependencias
flutter pub get

# 2. Regenerar código (Freezed + Riverpod + JSON)
dart run build_runner build 
# Parametro opcional 1 (watch) para que regenere automaticamente a medida que se guardan los cambios
# Parametro opcional 2 (--delete-conflicting-outputs) para eliminar conflictos durante la regeneracion

# 3. Lanzar en el dispositivo o emulador deseado
flutter run
```

> **Tip:** Si modificás algún modelo `@freezed` o provider `@riverpod`, volvé a ejecutar el paso 2.

### Correr los tests

```bash
flutter test
```

El suite de tests cubre:
- `GetPokemonListUseCase` – delega al repositorio y propaga excepciones
- `PokemonRepositoryImpl` – mapeo de modelos a entidades y traducción de errores
- `PokemonEntity` – propiedades calculadas: `formattedId`, `heightInM`, `primaryType`, etc.

---

## Internacionalización

La app incluye los idiomas **Español** (por defecto) e **Inglés**.  
Los archivos de traducciones están en `lib/l10n/app_es.arb` y `lib/l10n/app_en.arb`.  
El locale activo lo gestiona el provider `LocaleNotifier` de Riverpod y se puede cambiar desde la pantalla de Perfil en tiempo de ejecución, sin reiniciar la app.

Para agregar un nuevo idioma:
1. Crear `lib/l10n/app_<locale>.arb` con las mismas claves.
2. Agregar el código de locale a `supportedLocales` en `lib/app.dart`.

---

## Seguridad

- Todo el tráfico HTTP va a `https://pokeapi.co` (sólo TLS).
- El `_LoggingInterceptor` de Dio está envuelto en `assert()`, por lo que **sólo se ejecuta en builds de debug** y se elimina en release.
- No se almacenan ni transmiten claves de API ni credenciales de usuario.
- Los favoritos se guardan localmente con `SharedPreferences` (sin sincronización en la nube).

---

## Uso de IA

Se utilizó GitHub Copilot (Claude Sonnet) durante el desarrollo para:

- Generar el esqueleto de la estructura de carpetas de Clean Architecture y los archivos de boilerplate.
Para este punto se realizaron modificaciones: Al determinar que el tamaño del proyecto es chico, se decidio utilizar una unica Feature, en vez de separar cada pantalla en su Feature correspondiente
- Producir los archivos de traducción ARB para ambos locales.
- Escribir los stubs de tests unitarios con `mockito`.
- Diagnosticar y corregir warnings de `flutter analyze` (imports no utilizados, `invalid_annotation_target` en parámetros de factory de Freezed, etc.).

Todo código generado por IA fue revisado, comprendido y corregido donde fue necesario por el desarrollador.
