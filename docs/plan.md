# User Stories and Requirements

---

## EPIC 0 — Project Initialization & Skeleton

### Story 0.1 — Create Base Structure

**As a** developer

**I want to** have a project skeleton with predefined folders, dependencies, and initial architecture

**In order to** start implementing features without friction.

#### Related Requirements

* **NFR:** Architecture — Layer separation.
* **NFR:** Scalability — Feature-first approach.

#### Tasks

* [ ] Initialize Flutter/Riverpod project.
* [ ] Define folder structure: `models`, `entities`, `repositories`, `usecases`, `screens`, `widgets`, `providers`.
* [ ] Configure core dependencies: `GoRouter`, `Riverpod`, `cached_network_image`.

---

## EPIC 1 — Navigation

### Story 1.1 — Configure Routes

**As a** user

**I want to** navigate between the gnome list and the details screen

**In order to** explore the full information of each inhabitant.

#### Related Requirements

* **FR3:** Enable navigation to details.
* **NFR:** Responsiveness — Smooth transitions.

#### Tasks

* [ ] Configure `GoRouter`.
* [ ] Routes: `/` (List), `/gnome/:id` (Details).

---

## EPIC 2 — Gnome Visualization

### Story 2.1 — View Inhabitant List

**As a** hero

**I want to** see all gnomes with their images and names

**In order to** identify whom to trade with.

#### Related Requirements

* **FR1:** Fetch data from remote endpoint.
* **FR2:** Show gnome list with image and name.
* **FR11:** Images must be cached.
* **NFR:** Partial Offline — Cached images.
* **NFR:** Performance — UI must never block.

#### Tasks

* [ ] Create `GnomeModel`.
* [ ] Create `Gnome` entity.
* [ ] Create `GnomeRemoteDatasource`.
* [ ] Implement `fetchGnomes()`.
* [ ] Create `GnomeRepositoryImpl`.
* [ ] Create `GetAllGnomesUseCase`.
* [ ] Create `gnomeListProvider`.
* [ ] Create `GnomeListScreen`.
* [ ] Create `GnomeListItem` widget.
* [ ] Implement states: Loading / Error / Data.
* [ ] Add pull-to-refresh functionality.

---

### Story 2.2 — Search and Filters

**As a** hero

**I want to** search and filter gnomes by name, hair color, profession, age, or height

**In order to** find them quickly by combining multiple criteria.

#### Related Requirements

* **FR5 — FR8:** Filter by hair, profession, age, and height.
* **FR9:** Combined filters.
* **FR10:** Clear filters option.
* **NFR:** Performance — UI must never block.

#### Tasks

* [ ] Create `searchQueryProvider`.
* [ ] Create `filteredGnomeProvider`.
* [ ] Add SearchBar UI.
* [ ] Add Filter UI (color, profession, age, height).
* [ ] Optimize search with debounce.

---

## EPIC 3 — Gnome Details

### Story 3.1 — View Complete Information

**As a** hero

**I want to** see all the information of a specific gnome

**In order to** learn about their traits and relationships.

#### Related Requirements

* **FR3:** Navigation to details.
* **FR4:** Show professions and friends.
* **NFR:** Responsiveness — Smooth transitions.

#### Tasks

* [ ] Create `GnomeDetailScreen`.
* [ ] Pass ID via navigation.
* [ ] Fetch gnome data from global provider.
* [ ] Display: age, weight, height, hair color, professions, and friends.

### Story 3.2 — View Professions

* [ ] Create `ProfessionChip` widget.
* [ ] Ensure adaptive layout for multiple professions.

### Story 3.3 — View Friends

* [ ] Map friend names to `Gnome` objects.
* [ ] Create clickable friends list.
* [ ] Enable recursive navigation to friend details.

---

## EPIC 4 — UX & Performance

### Story 4.1 — Image Caching

* [ ] Integrate `cached_network_image`.
* [ ] Implement placeholders and error widgets.
* **NFR:** Partial Offline — Cached images.

### Story 4.2 — Non-blocking UI

* [ ] Use `FutureProvider` for async data.
* [ ] Minimize `setState` usage via Riverpod.
* [ ] Add Skeleton loaders for better perceived performance.

### Story 4.3 — Error Handling

* [ ] Create base `Failure` class.
* [ ] Map network errors (DioException).
* [ ] Implement a "Retry" button.
* **NFR:** Errors — Display user-friendly error messages.

---

## EPIC 5 — Clean Architecture

### Story 5.1 — Layer Separation

* [ ] Implement Model ↔ Entity mappers.
* [ ] Ensure Repositories use abstractions.
* [ ] Keep UseCases independent of Flutter/UI.
* **NFR:** Architecture — Separation of concerns.

### Story 5.2 — State Management

* [ ] Organize Riverpod providers: `gnomeListProvider`, `selectedGnomeProvider`, `searchProvider`.
* **NFR:** State — Riverpod mandatory.

---

## Functional Requirements (FR) ↔ Stories Mapping

| ID | Requirement | Related Story(ies) |
| --- | --- | --- |
| FR1 | Fetch data from remote endpoint | 2.1 |
| FR2 | Show gnome list with image/name | 2.1 |
| FR3 | Enable navigation to details | 1.1, 3.1 |
| FR4 | Show professions and friends | 3.1, 3.2, 3.3 |
| FR5 | Filter by hair color | 2.2 |
| FR6 | Filter by profession | 2.2 |
| FR7 | Filter by age range | 2.2 |
| FR8 | Filter by height range | 2.2 |
| FR9 | Combined filters | 2.2 |
| FR10 | Clear filters | 2.2 |
| FR11 | Image caching | 2.1, 4.1 |

---

## Non-Functional Requirements (NFR) ↔ Stories Mapping

| Category | Requirement | Related Story(ies) |
| --- | --- | --- |
| Performance | UI must never block | 2.1, 2.2, 4.2 |
| Responsiveness | Smooth transitions | 1.1, 3.1 |
| Architecture | Layer separation | 0.1, 5.1 |
| Scalability | Feature-first approach | 0.1, 5.1 |
| State | Mandatory Riverpod | 5.2 |
| Errors | Friendly error + Retry | 4.3 |
| Partial Offline | Cached images | 2.1, 4.1 |
