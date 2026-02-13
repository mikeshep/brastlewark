

# Engineering Requirements Document (ERD)

**Proyecto:** Brastlewark Gnome Browser  
**Plataforma:** Flutter (iOS & Android)  
**Duración estimada:** 6–8 horas  
**Objetivo:** Permitir a los usuarios explorar y filtrar habitantes de Brastlewark de forma rápida y simple.

---

## 1. Objetivo del Sistema

Desarrollar una app móvil que consuma datos de un censo de gnomos y permita:

* Explorar habitantes
* Ver detalles
* Filtrar por atributos relevantes
* Mantener UI fluida incluso con red lenta

---

## 2. Usuarios

**Usuario final:** Héroes aventureros que llegan a Brastlewark  
**Contexto de uso:** 
* Están en medio de misiones
* Tienen poco tiempo y atención
* Necesitan decisiones rápidas

---

## 3. Alcance

### ✔ Incluido

* Lista de gnomos
* Pantalla de detalle
* Filtros avanzados
* Cache de imágenes
* Manejo de errores
* Arquitectura limpia

### ❌ No incluido

* Persistencia local de datos
* Login
* Backend propio
* Edición de datos

---

## 4. Requisitos Funcionales

| ID   | Requisito                                              |
| ---- | ------------------------------------------------------ |
| FR1  | La app debe obtener datos desde el endpoint remoto     |
| FR2  | Mostrar lista de gnomos con imagen, nombre             |
| FR3  | Permitir navegación a detalle                          |
| FR4  | Mostrar profesiones y amigos                           |
| FR5  | Permitir filtrar por color de cabello                  |
| FR6  | Permitir filtrar por profesión                         |
| FR7  | Permitir filtrar por rango de edad                     |
| FR8  | Permitir filtrar por rango de altura                   |
| FR9  | Los filtros deben combinarse                           |
| FR10 | El usuario puede limpiar filtros                       |
| FR11 | Las imágenes deben cachearse                           |

---

## 5. Requisitos No Funcionales

| Categoría       | Requisito                      |
| --------------- | ------------------------------ |
| Performance     | UI nunca debe bloquearse       |
| Responsividad   | Transiciones suaves            |
| Arquitectura    | Separación en capas            |
| Escalabilidad   | Feature-first                  |
| Estado          | Riverpod obligatorio           |
| Errores         | Mostrar error amigable y retry |
| Offline parcial | Imágenes cacheadas             |

---

## 6. Arquitectura

Patrón: **Clean Architecture + Riverpod**

Capas:

* Presentation
* Domain
* Data
* Core

```
lib/
│
├── core/
│   ├── network/
│   ├── error/
│   └── utils/
│
├── features/gnomes/
│   ├── data/
│   │   ├── models/
│   │   ├── datasources/
│   │   └── repositories/
│   │
│   ├── domain/
│   │   ├── entities/
│   │   ├── repositories/
│   │   └── usecases/
│   │
│   └── presentation/
│       ├── providers/
│       ├── screens/
│       └── widgets/
``` 


Separación estricta de responsabilidades.

---

## 7. Flujo de Datos

1. UI solicita lista
2. Provider llama UseCase
3. UseCase llama Repository
4. Repository llama Datasource
5. API responde
6. Mapper transforma
7. Provider notifica UI

---

## 8. Sistema de Filtros

| Filtro     | Tipo         |
| ---------- | ------------ |
| Hair Color | Multi select |
| Profession | Multi select |
| Age        | Range        |
| Height     | Range        |

Se aplica en memoria, sin nueva llamada de red.

---

## 9. Manejo de Estado

* FutureProvider → carga datos
* StateNotifier → filtros
* Provider derivado → lista filtrada

---

## 10. Manejo de Errores

| Escenario    | Solución               |
| ------------ | ---------------------- |
| Sin internet | Pantalla error + retry |
| Timeout      | Retry automático       |
| Imagen falla | Placeholder            |

---

## 11. UX

* Lista simple
* Card por gnomo
* Bottom sheet de filtros
* Feedback visual de carga

---

## 12. Dependencias

| Librería             | Uso        |
| -------------------- | ---------- |
| flutter_riverpod     | estado     |
| dio/http             | red        |
| cached_network_image | imágenes   |
| go_router            | navegación |

---

## 13. Riesgos

| Riesgo             | Mitigación             |
| ------------------ | ---------------------- |
| JSON inconsistente | Modelos robustos       |
| Imágenes pesadas   | Cache                  |
| Filtros lentos     | Computación en memoria |

---




































## 14. Criterios de Aceptación

* La app carga datos correctamente
* Filtros funcionan combinados
* Navegación fluida
* Arquitectura separada
* Código legible



# 1. Modelo de Datos

## Entidades principales

### **Gnome**

| Campo        | Tipo   | Notas         |
| ------------ | ------ | ------------- |
| id           | int    | PK            |
| name         | string |               |
| age          | int    |               |
| weight       | double |               |
| height       | double |               |
| hairColor    | string |               |
| thumbnailUrl | string | imagen remota |

---

### **Profession**

| Campo | Tipo       |
| ----- | ---------- |
| id    | int (auto) |
| name  | string     |

**Relación:**
🧙 Gnome **N:M** Profession
Un gnomo puede tener varios trabajos.

---

### **Friendship**

| Campo         | Tipo |
| ------------- | ---- |
| gnomeId       | int  |
| friendGnomeId | int  |

**Relación:**
🧙 Gnome **N:M** Gnome (self relationship)
Puede no tener amigos.

---

## 🔗 Relaciones finales

```
Gnome 1---< GnomeProfession >---1 Profession
Gnome 1---< Friendship >---1 Gnome
```

> ⚠️ El JSON trae strings para profesiones y amigos por nombre, pero en la app los normalizamos como entidades.

---


---

### Flujo de datos

```
UI → Riverpod Provider → UseCase → Repository → RemoteDatasource → API
``` 

---