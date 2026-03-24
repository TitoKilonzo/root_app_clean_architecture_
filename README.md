# 🚀 RootApp — Flutter Clean Architecture

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/Architecture-Clean-blueviolet?style=for-the-badge" />
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" />
</p>

> **A well-structured Flutter project isn't just about clean code — it's about scalability, maintainability, and long-term success.**

This repository is a **production-ready Flutter project template** that implements **Clean Architecture** with a clear separation of concerns across distinct layers. Use it as a starting point for any Flutter application.

---

## 📐 Architecture Overview

```
root_app/
├── lib/
│   ├── src/
│   │   ├── core/                        # 🔵 Shared utilities & constants
│   │   │   ├── constants/
│   │   │   │   └── app_constants.dart
│   │   │   ├── errors/
│   │   │   │   ├── exceptions.dart
│   │   │   │   └── failures.dart
│   │   │   ├── usecases/
│   │   │   │   └── usecase.dart
│   │   │   └── utils/
│   │   │       └── typedefs.dart
│   │   │
│   │   ├── data/                        # 🟠 APIs, local DB, repositories
│   │   │   ├── datasources/
│   │   │   │   ├── local/
│   │   │   │   │   └── user_local_datasource.dart
│   │   │   │   └── remote/
│   │   │   │       └── user_remote_datasource.dart
│   │   │   ├── models/
│   │   │   │   └── user_model.dart
│   │   │   └── repositories/
│   │   │       └── user_repository_impl.dart
│   │   │
│   │   ├── domain/                      # 🟢 Business logic & use cases
│   │   │   ├── entities/
│   │   │   │   └── user.dart
│   │   │   ├── repositories/
│   │   │   │   └── user_repository.dart
│   │   │   └── usecases/
│   │   │       └── get_user.dart
│   │   │
│   │   ├── presentation/                # 🔷 All UI — screens, widgets, nav
│   │   │   ├── common/
│   │   │   │   ├── buttons.dart
│   │   │   │   └── inputs.dart
│   │   │   ├── components/
│   │   │   │   ├── loading_widget.dart
│   │   │   │   └── error_widget.dart
│   │   │   ├── dialogs/
│   │   │   │   └── home_screen.dart
│   │   │   ├── navigation/
│   │   │   │   ├── app_router.dart
│   │   │   │   └── navigation_service.dart
│   │   │   ├── screens/
│   │   │   │   ├── auth/
│   │   │   │   │   ├── login.dart
│   │   │   │   │   └── signup.dart
│   │   │   │   ├── home/
│   │   │   │   │   ├── home_screen.dart
│   │   │   │   │   └── home_controller.dart
│   │   │   │   └── settings/
│   │   │   │       └── settings_screen.dart
│   │   │   └── themes/
│   │   │       ├── app_theme.dart
│   │   │       └── navigation_servicee.dart
│   │   │
│   │   ├── services/                    # 🟡 Standalone logical modules
│   │   │   ├── api/
│   │   │   │   └── api_client.dart
│   │   │   ├── auth/
│   │   │   │   └── auth_service.dart
│   │   │   └── storage/
│   │   │       └── storage_service.dart
│   │   │
│   │   └── state_management/            # 🟣 Global state, notifiers
│   │       └── app_state_notifier.dart
│   │
│   ├── app.dart                         # Barrel exports
│   └── main.dart                        # App entry point
│
└── test/                                # 🧪 Automated tests
    ├── unit/
    │   └── get_user_test.dart
    ├── widget/
    │   └── home_screen_test.dart
    └── integration/
        └── auth_flow_test.dart
```

---

## 🧱 Layer Breakdown

### 🔵 Core
Shared utilities used across the entire application. Has **zero dependencies** on other layers.

| File | Purpose |
|---|---|
| `app_constants.dart` | API base URLs, timeouts, app-wide keys |
| `failures.dart` | Domain-level failure types (`ServerFailure`, `CacheFailure`) |
| `exceptions.dart` | Data-layer exceptions thrown before conversion to failures |
| `typedefs.dart` | `ResultFuture<T>`, `DataMap` – shorthand types using `fpdart` |
| `usecase.dart` | Abstract `UseCase<Type, Params>` contract |

**Packages:** `fpdart`, `equatable`

---

### 🟠 Data
Handles all data sources — remote APIs and local databases — and provides concrete implementations of domain repository contracts.

| Folder | Purpose |
|---|---|
| `datasources/remote/` | Dio HTTP calls; throws `ServerException` on failure |
| `datasources/local/` | Hive/Drift cache reads & writes; throws `CacheException` |
| `models/` | JSON-serializable DTOs that extend domain entities |
| `repositories/` | Implements domain repository interfaces; coordinates remote + local |

**Packages:** `dio`, `hive`, `drift`

---

### 🟢 Domain
The heart of the application — **pure Dart, no Flutter, no external dependencies**. Can be tested entirely in isolation.

| Folder | Purpose |
|---|---|
| `entities/` | Plain Dart objects (e.g., `User`) with value equality via `equatable` |
| `repositories/` | Abstract contracts the Data layer must satisfy |
| `usecases/` | Single-responsibility business operations (e.g., `GetUser`) |

**Packages:** `fpdart`, `equatable`

---

### 🔷 Presentation
Everything visible to the user. Organized into sub-folders by responsibility.

| Sub-folder | Purpose |
|---|---|
| `common/` | Shared, reusable widgets — `PrimaryButton`, `AppTextField` |
| `components/` | Composite widgets — `LoadingWidget`, `AppErrorWidget` |
| `dialogs/` | Dialog widgets scoped to specific screens |
| `screens/` | Full-screen views, each with its own local controller |
| `navigation/` | `AppRouter` (route definitions) + `NavigationService` (programmatic nav) |
| `themes/` | `AppTheme` with light & dark `ThemeData` |

**Packages:** `fpdart`, `freezed` (for state/widget models)

---

### 🟡 Services
Standalone modules that don't fit neatly into Clean Architecture layers — they serve both Data and Presentation layers.

| Service | Purpose |
|---|---|
| `ApiClient` | Configures Dio with interceptors, timeouts, and base URL |
| `AuthService` | Login, logout, session validation logic |
| `StorageService` | Wraps Hive for simple key-value local persistence |

---

### 🟣 State Management
Global app state that spans multiple screens — theme mode, authentication status, locale, etc.

| File | Purpose |
|---|---|
| `app_state_notifier.dart` | `ChangeNotifier`-based global state; easily swap for Riverpod/Bloc |

---

### 🧪 Testing
All tests are organized by type to match standard Flutter conventions.

| Folder | Purpose |
|---|---|
| `unit/` | Pure Dart tests for use-cases and repositories |
| `widget/` | `testWidgets` for individual widget rendering |
| `integration/` | Full end-to-end user flow tests |

---

## ⚙️ Getting Started

### Prerequisites
- Flutter SDK `>=3.0.0`
- Dart SDK `>=3.0.0`

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/TitoKilonzo/root_app.git
cd root_app

# 2. Install dependencies
flutter pub get

# 3. Run code generation (freezed + hive adapters)
dart run build_runner build --delete-conflicting-outputs

# 4. Run the app
flutter run
```

### Running Tests

```bash
# Unit & widget tests
flutter test

# Integration tests
flutter test integration_test/
```

---

## 📦 Dependencies

| Package | Version | Purpose |
|---|---|---|
| [`fpdart`](https://pub.dev/packages/fpdart) | ^1.1.0 | Functional programming: `Either`, `Option`, `Task` |
| [`equatable`](https://pub.dev/packages/equatable) | ^2.0.5 | Value equality for entities and models |
| [`dio`](https://pub.dev/packages/dio) | ^5.4.0 | HTTP client with interceptors |
| [`hive`](https://pub.dev/packages/hive) | ^2.2.3 | Lightweight local key-value storage |
| [`hive_flutter`](https://pub.dev/packages/hive_flutter) | ^1.1.0 | Flutter Hive integration |
| [`drift`](https://pub.dev/packages/drift) | ^2.15.0 | Type-safe reactive SQLite database |
| [`freezed_annotation`](https://pub.dev/packages/freezed_annotation) | ^2.4.1 | Immutable state model annotations |

**Dev dependencies:** `freezed`, `build_runner`, `hive_generator`, `flutter_lints`

---

## 🗺️ Architecture Principles

This project strictly follows **Uncle Bob's Clean Architecture**:

1. **Dependency Rule** — Dependencies always point inward. Outer layers know about inner layers; inner layers know nothing about outer layers.
2. **Separation of Concerns** — Each layer has a single, well-defined responsibility.
3. **Testability** — Business logic (Domain) is fully testable without Flutter or external services.
4. **Scalability** — Adding a new feature means adding files to existing folders, not restructuring the project.

```
 ┌──────────────────────────────────┐
 │         Presentation             │  ← UI only
 │  ┌────────────────────────────┐  │
 │  │         Data               │  │  ← DTOs, APIs, Cache
 │  │  ┌──────────────────────┐  │  │
 │  │  │       Domain         │  │  │  ← Entities, UseCases
 │  │  │  ┌────────────────┐  │  │  │
 │  │  │  │     Core       │  │  │  │  ← Utils, Constants
 │  │  │  └────────────────┘  │  │  │
 │  │  └──────────────────────┘  │  │
 │  └────────────────────────────┘  │
 └──────────────────────────────────┘
           Dependencies flow inward ➜
```

---

## 🔄 Data Flow Example

```
UI (LoginScreen)
  └─► AuthService.login()
        └─► UserRemoteDataSource.getUserById()  [Dio HTTP call]
              └─► UserModel.fromJson()           [parse response]
                    └─► UserRepositoryImpl       [cache + return]
                          └─► GetUser UseCase    [Either<Failure, User>]
                                └─► LoginScreen  [render success/error]
```

---

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Commit your changes: `git commit -m 'feat: add your feature'`
4. Push to the branch: `git push origin feature/your-feature`
5. Open a Pull Request

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

## 👤 Author

**Tito Kilonzo Kinyambu**

[![GitHub](https://img.shields.io/badge/GitHub-TitoKilonzo-181717?style=flat&logo=github)](https://github.com/TitoKilonzo)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-titokinyambu-0077B5?style=flat&logo=linkedin)](https://linkedin.com/in/titokinyambu)

---

<p align="center">Built with ❤️ using Flutter · Clean Architecture · Scalability First</p>
