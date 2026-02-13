

# Historias de Usuario y Requisitos

---

## EPIC 0 — Inicialización y Skeleton del Proyecto

### Historia 0.1 — Crear estructura base

**Como** desarrollador  
**Quiero** tener el skeleton del proyecto con carpetas, dependencias y arquitectura inicial  
**Para** poder empezar a implementar las funcionalidades sin fricciones

#### Requisitos relacionados

* **NFR:** Arquitectura — Separación en capas
* **NFR:** Escalabilidad — Feature-first

#### Tareas

* [ ] Configurar proyecto Flutter/Riverpod
* [ ] Definir carpetas: `models`, `entities`, `repository`, `usecases`, `screens`, `widgets`, `providers`
* [ ] Configurar dependencias básicas: `GoRouter`, `Riverpod`, `cached_network_image`

---

## EPIC 1 — Navegación

### Historia 1.1 — Configurar rutas

**Como** usuario
**Quiero** navegar entre lista de gnomos y detalle
**Para** explorar la información completa de cada gnome

#### Requisitos relacionados

* FR3 — Permitir navegación a detalle
* **NFR:** Responsividad — Transiciones suaves

#### Tareas

* [ ] Configurar `GoRouter`
* [ ] Rutas: `/` lista, `/gnome/:id`

---

## EPIC 2 — Visualizar Gnomos

### Historia 2.1 — Ver lista de habitantes

**Como** héroe
**Quiero** ver todos los gnomos con su imagen y nombre
**Para** saber con quién comerciar

#### Requisitos relacionados

* FR1 — Obtener datos desde el endpoint remoto
* FR2 — Mostrar lista de gnomos con imagen y nombre
* FR11 — Las imágenes deben cachearse
* **NFR:** Offline parcial — Imágenes cacheadas
* **NFR:** Performance — UI nunca debe bloquearse

#### Tareas

* [ ] Crear modelo `GnomeModel`
* [ ] Crear entidad `Gnome`
* [ ] Crear `GnomeRemoteDatasource`
* [ ] Implementar `fetchGnomes()`
* [ ] Crear `GnomeRepositoryImpl`
* [ ] Crear `GetAllGnomesUseCase`
* [ ] Crear `gnomeListProvider`
* [ ] Crear `GnomeListScreen`
* [ ] Crear widget `GnomeListItem`
* [ ] Implementar estados: loading / error / data
* [ ] Agregar pull-to-refresh

---

### Historia 2.2 — Búsqueda y filtros

**Como** héroe
**Quiero** buscar y filtrar gnomos por nombre, color de cabello, profesión, edad o altura
**Para** encontrarlos rápido y combinar varios criterios

#### Requisitos relacionados

* FR5 — Filtrar por color de cabello
* FR6 — Filtrar por profesión
* FR7 — Filtrar por rango de edad
* FR8 — Filtrar por rango de altura
* FR9 — Los filtros deben combinarse
* FR10 — El usuario puede limpiar filtros
* **NFR:** Performance — UI nunca debe bloquearse

#### Tareas

* [ ] Crear `searchQueryProvider`
* [ ] Crear `filteredGnomeProvider`
* [ ] Agregar SearchBar UI
* [ ] Agregar UI para filtros (color, profesión, edad, altura)
* [ ] Optimizar con debounce

---

## EPIC 3 — Detalle del Gnome

### Historia 3.1 — Ver información completa

**Como** héroe
**Quiero** ver toda la información de un gnome
**Para** conocer sus características y relaciones

#### Requisitos relacionados

* FR3 — Permitir navegación a detalle
* FR4 — Mostrar profesiones y amigos
* **NFR:** Responsividad — Transiciones suaves

#### Tareas

* [ ] Crear `GnomeDetailScreen`
* [ ] Pasar ID por navegación
* [ ] Obtener gnome desde provider global
* [ ] Mostrar: edad, peso, altura, color de cabello, profesiones, amigos

### Historia 3.2 — Ver profesiones

* [ ] Widget `ProfessionChip`
* [ ] Diseño adaptable a múltiples profesiones

### Historia 3.3 — Ver amigos

* [ ] Resolver nombres a objetos Gnome
* [ ] Lista de amigos clicable
* [ ] Navegación recursiva a detalle

---

## EPIC 4 — UX & Performance

### Historia 4.1 — Cache de imágenes

* [ ] Integrar `cached_network_image`
* [ ] Placeholder
* [ ] Error widget
* **NFR:** Offline parcial — Imágenes cacheadas

### Historia 4.2 — UI no bloqueante

* [ ] Usar `FutureProvider`
* [ ] Evitar `setState`
* [ ] Skeleton loaders
* **NFR:** Performance — UI nunca debe bloquearse

### Historia 4.3 — Manejo de errores

* [ ] Crear `Failure` base
* [ ] Mapear errores de red
* [ ] Retry button
* **NFR:** Errores — Mostrar error amigable y retry

---

## EPIC 5 — Arquitectura limpia

### Historia 5.1 — Separación de capas

* [ ] Model ↔ Entity mapper
* [ ] Repository abstraction
* [ ] UseCases sin dependencia de Flutter
* **NFR:** Arquitectura — Separación en capas
* **NFR:** Escalabilidad — Feature-first

### Historia 5.2 — State Management

* [ ] Riverpod providers: gnomeListProvider, selectedGnomeProvider, searchProvider
* **NFR:** Estado — Riverpod obligatorio

---

## Tabla de Requisitos Funcionales (FR) ↔ Historias

| ID   | Requisito                                          | Historia(s) relacionada(s) |
| ---- | -------------------------------------------------- | -------------------------- |
| FR1  | La app debe obtener datos desde el endpoint remoto | 2.1                        |
| FR2  | Mostrar lista de gnomos con imagen, nombre         | 2.1                        |
| FR3  | Permitir navegación a detalle                      | 1.1, 3.1                   |
| FR4  | Mostrar profesiones y amigos                       | 3.1, 3.2, 3.3              |
| FR5  | Permitir filtrar por color de cabello              | 2.2                        |
| FR6  | Permitir filtrar por profesión                     | 2.2                        |
| FR7  | Permitir filtrar por rango de edad                 | 2.2                        |
| FR8  | Permitir filtrar por rango de altura               | 2.2                        |
| FR9  | Los filtros deben combinarse                       | 2.2                        |
| FR10 | El usuario puede limpiar filtros                   | 2.2                        |
| FR11 | Las imágenes deben cachearse                       | 2.1, 4.1                   |

---

## Tabla de Requisitos No Funcionales (NFR) ↔ Historias

| Categoría       | Requisito                      | Historia(s) relacionada(s) |
| --------------- | ------------------------------ | -------------------------- |
| Performance     | UI nunca debe bloquearse       | 2.1, 2.2, 4.2              |
| Responsividad   | Transiciones suaves            | 1.1, 3.1                   |
| Arquitectura    | Separación en capas            | 0.1, 5.1                   |
| Escalabilidad   | Feature-first                  | 0.1, 5.1                   |
| Estado          | Riverpod obligatorio           | 5.2                        |
| Errores         | Mostrar error amigable y retry | 4.3                        |
| Offline parcial | Imágenes cacheadas             | 2.1, 4.1                   |
