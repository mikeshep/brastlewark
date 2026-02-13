# Engineering Requirements Document (ERD)

**Project:** Brastlewark Gnome Browser

**Platform:** Flutter (iOS & Android)

**Estimated Duration:** 6–8 hours

**Objective:** Enable users to explore and filter Brastlewark inhabitants quickly and simply.

---

## 1. System Objective

Develop a mobile application that consumes census data for gnomes, allowing users to:

* Browse inhabitants.
* View detailed profiles.
* Filter by relevant attributes.
* Maintain a fluid UI even under slow network conditions.

---

## 2. Users

**End User:** Adventurous heroes arriving at Brastlewark.

**Usage Context:** * In the middle of active missions.

* Limited time and attention span.
* Need for rapid decision-making.

---

## 3. Scope

### ✔ In-Scope

* Inhabitant list.
* Detailed information screen.
* Advanced filtering system.
* Image caching.
* Robust error handling.
* Clean Architecture implementation.

### ❌ Out-of-Scope

* Local data persistence (database).
* User Authentication/Login.
* Custom Backend.
* Data editing/CRUD operations.

---

## 4. Functional Requirements

| ID | Requirement |
| --- | --- |
| FR1 | The app must fetch data from the remote endpoint. |
| FR2 | Display a list of gnomes including image and name. |
| FR3 | Enable navigation to a detailed view. |
| FR4 | Display professions and friends list. |
| FR5 | Filter by hair color. |
| FR6 | Filter by profession. |
| FR7 | Filter by age range. |
| FR8 | Filter by height range. |
| FR9 | Filters must be combinable (logical AND). |
| FR10 | User must be able to clear all filters. |
| FR11 | Images must be cached for performance. |

---

## 5. Non-Functional Requirements

| Category | Requirement |
| --- | --- |
| Performance | UI thread must never be blocked. |
| Responsiveness | Smooth transitions and "snappy" feel. |
| Architecture | Strict layer separation. |
| Scalability | Feature-first folder structure. |
| State Mgmt | Riverpod as the mandatory state manager. |
| Error Handling | User-friendly error screens with retry logic. |
| Offline Partial | Cached images available without connection. |

---

## 6. Architecture

**Pattern:** Clean Architecture + Riverpod

**Layers:**

* **Presentation:** UI, Widgets, and Providers.
* **Domain:** Business logic, Entities, and Use Case definitions.
* **Data:** Repositories implementations, Models (JSON parsing), and Datasources.
* **Core:** Common utilities, network configurations, and error types.

```text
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

---

## 7. Data Flow

1. **UI** requests the list.
2. **Provider** calls the **UseCase**.
3. **UseCase** calls the **Repository**.
4. **Repository** calls the **Datasource**.
5. **API** responds with raw data.
6. **Mappers** transform Models into Entities.
7. **Provider** updates and notifies the **UI**.

---

## 8. Filtering System

| Filter | Type |
| --- | --- |
| Hair Color | Multi-select |
| Profession | Multi-select |
| Age | Range Slider |
| Height | Range Slider |

*Note: Filters are applied in-memory to ensure instant feedback without additional network calls.*

---

## 9. State Management

* **FutureProvider:** Handles initial data fetching and loading states.
* **StateProvider/Notifier:** Manages the current filter state.
* **Derived Provider (computed):** Returns the filtered list by combining the data and filter states.

---

## 10. Error Handling

| Scenario | Solution |
| --- | --- |
| No Internet | Error screen + Retry button. |
| Request Timeout | Automatic retry or friendly warning. |
| Image Load Failure | Display local placeholder. |

---

## 11. UX Design

* Simple, high-contrast list.
* Informative cards per gnome.
* Filter system accessible via Bottom Sheet.
* Visual feedback (shimmers or loaders) during data transit.

---

## 12. Key Dependencies

| Library | Use Case |
| --- | --- |
| `flutter_riverpod` | State management |
| `dio` | HTTP networking |
| `cached_network_image` | Image persistence/performance |
| `go_router` | Declarative navigation |
| `fpdart` | Functional error handling |

---

## 13. Data Model

### **Gnome Entity**

| Field | Type | Notes |
| --- | --- | --- |
| id | int | Primary Key |
| name | string |  |
| age | int |  |
| weight | double |  |
| height | double |  |
| hairColor | string |  |
| thumbnailUrl | string | Remote image URL |

### **Relationships**

* **Profession:** M:N (A gnome can have multiple jobs).
* **Friendship:** M:N (Self-relationship; a gnome can have multiple gnome friends).

---

## 14. Acceptance Criteria

* Data loads correctly from the provided URL.
* Combined filters work as expected.
* Smooth navigation between screens.
* Architecture remains decoupled and testable.
* Code is clean and well-documented.
