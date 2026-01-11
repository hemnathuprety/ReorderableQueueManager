# ReorderableQueueManager

## Overview

ReorderableQueueManager is a Flutter-based project designed to manage a reorderable queue of items in an efficient, scalable, and platform-independent way. The project focuses on clean architecture, optimized state handling, and minimizing unnecessary database writes when queue order changes.

---

## Setup Instructions

### Prerequisites

* Flutter SDK (latest stable version)
* Dart SDK (included with Flutter)
* Android Studio / Xcode (for mobile builds)

Verify Flutter installation:

```bash
flutter doctor
```

### Project Setup

1. Clone the repository:

```bash
git clone https://github.com/hemnathuprety/ReorderableQueueManager.git
cd ReorderableQueueManager
```

2. Install dependencies:

```bash
flutter pub get
```

3. Run the application:

* Android:

```bash
flutter run -d android
```

* iOS:

```bash
flutter run -d ios
```

* Web:

```bash
flutter run -d chrome
```

4. Run tests:

```bash
flutter test
```

---

## Architecture Decisions

The project follows a **layered architecture** to ensure separation of concerns, testability, and future scalability.

### Layers

* **UI Layer**

    * Flutter widgets and screens
    * Responsible only for rendering UI and handling user interactions

* **State Management Layer**

    * Manages queue state and reorder events
    * Acts as a bridge between UI and business logic
    * Can be implemented using Provider, Riverpod, or BLoC

* **Domain / Business Logic Layer**

    * Contains queue manipulation logic (insert, remove, reorder)
    * Independent of UI and database

* **Data Layer**

    * Handles persistence (e.g., SQLite, Hive)
    * Abstracted via repositories to allow easy replacement of storage engines

This separation allows the UI to remain lightweight while keeping business logic reusable and testable.

---

## Database Write Optimization Explanation

Reordering items frequently can cause excessive database writes if each reorder action is persisted immediately. To avoid performance issues, the project is designed with the following optimizations in mind:

### 1. In-Memory First Updates

* Reorder actions update the in-memory queue state immediately
* UI updates are instant and smooth

### 2. Debounced Persistence

* Database writes are delayed using a debounce mechanism
* Multiple reorder operations within a short time window result in a single database write

### 3. Delta-Based Updates

* Only items whose positions have changed are persisted
* Avoids rewriting the entire queue table

### 4. Transactional Writes

* Multiple updates are grouped inside a single database transaction
* Reduces disk I/O overhead and ensures consistency

These strategies significantly improve performance, especially when users reorder items rapidly.

---

## Assumptions Made

* The queue is maintained as an ordered list with unique item identifiers
* Reorder operations are frequent and should not block the UI
* Database persistence is required for restoring queue order after app restarts

---

## License

No license has been specified yet. Add an appropriate license if the project is intended for open-source distribution.
