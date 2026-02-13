# Brastlewark - Gnome Census Browser

A Flutter mobile application developed for the **KAVAK** team. This tool allows heroes to explore the census of the town of Brastlewark, making it easy to identify inhabitants, their professions, and social connections while they are busy dealing with Orcs.

## 📑 Strategic Documentation

To understand the technical decisions and workflow, please refer to the following documents:

* [Engineering Requirements Document (ERD)](docs/erd.md) – *In-depth technical details on architecture and design decisions.*
* [User Stories and Requirements](docs/plan.md.md) – *Defined needs and acceptance criteria.*

---

## 🏗️ Architecture & Technologies

The project is built following **Clean Architecture** principles, ensuring a strict separation of concerns between Data, Domain, and Presentation layers.

* **State Management:** [Riverpod](https://www.google.com/search?q=https://riverpod.dev/) (focused on scalability and testability).
* **Architectural Pattern:** Clean Architecture (detailed breakdown available in the **ERD**).
* **Functional Programming:** Utilized `fpdart` for robust, predictable error handling.
* **Networking:** [Dio](https://www.google.com/search?q=https://pub.dev/packages/dio) with custom interceptors and non-blocking asynchronous states.
* **UI/UX:** Responsive design optimized for quick navigation and "snappiness."

---

## 📸 Demo (Videos)

See the application in action, focusing on fluidity and ease of use:

| Detail Flow | Filter System |
| [detail](docs/gifs/detail.gif) | [filters](docs/gifs/filters.gif) |
|  |  |
| *Full exploration of inhabitant information.* | *Quick search by name and professions.* |

---

## 🛠️ Project Management

**JIRA** was used to organize tasks, sprints, and track requirements, ensuring an agile and structured development process.

| Task Board | Backlog & Progress |
| [Tasks](docs/images/tasks.png) | [Dashboard](docs/images/dashboard.png) |
|  |  |

---

## 🚀 Key Features

* **API Consumption:** Efficient data fetching from the Brastlewark census server.
* **Image Caching:** Implemented persistence to improve performance and reduce network overhead.
* **Advanced Filtering:** Search by multiple criteria without blocking the UI thread.
* **Error Handling:** Functional approach to catch and display network or data errors gracefully.
* **Responsiveness:** UI designed to remain interactive even during heavy operations.

---

## ⚙️ Installation & Setup

1. **Clone the repository:**
```bash
git clone https://github.com/your-username/brastlewark.git

```


2. **Install dependencies:**
```bash
flutter pub get

```


3. **Generate localization (l10n) and models:**
```bash
flutter gen-l10n
# If using build_runner for models/json:
flutter pub run build_runner build --delete-conflicting-outputs

```


4. **Run the app:**
```bash
flutter run

```