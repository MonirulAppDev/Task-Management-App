# 🚀 Advanced Clean Architecture Flutter Boilerplate

An industry-standard, high-performance, developer-friendly, and highly scalable starting template for Flutter projects. 

This boilerplate has been designed to meet strict enterprise standards. It uses a **hybrid Clean Architecture** (Feature-driven with a shared Core layer) to ensure strict separation of concerns, rapid development speed, ease of unit testing, and zero friction as teams and project scopes grow.

---

## 🎯 Architecture Pillars

This architecture splits the codebase into two major structural divisions:
1. **`core/`**: Shared system blocks that are feature-independent (networking, themes, common widgets, storage interfaces, routing).
2. **`features/`**: Feature-driven business modules containing their own decoupled **Clean Architecture layers** (Data, Domain, Presentation).

```mermaid
graph TD
    subgraph Core ["Shared Core Layer"]
        Network["core/network (ApiResult, Dio, Interceptors)"]
        Theme["core/theme (M3 Custom Light & Dark Themes)"]
        DI["core/di (GetIt + Injectable Container)"]
        Routing["core/routing (AutoRoute Config)"]
        Storage["core/storage (SharedPref Wrappers)"]
    end

    subgraph Feature ["Features (e.g., Auth)"]
        subgraph Presentation_Layer ["1. Presentation Layer (UI & State)"]
            UI["Screens & Custom Widgets"]
            State["State Machine (AuthState)"]
            Notifier["Riverpod code-generated Notifiers"]
        end

        subgraph Domain_Layer ["2. Domain Layer (Pure Business Rules)"]
            Entities["Entities (UserEntity)"]
            Contracts["Contracts (AuthRepository Interface)"]
        end

        subgraph Data_Layer ["3. Data Layer (Data & Cache)"]
            Models["DTOs / Models (UserDto with @JsonSerializable)"]
            RepoImpl["Repository Implementations (AuthRepositoryImpl)"]
        end
    end

    Notifier --> Contracts
    RepoImpl -- Implements --> Contracts
    RepoImpl --> Models
    Models --> Entities
    UI --> Notifier
    UI --> State
    RepoImpl --> Network
```

---

## 📂 Boilerplate Structure

Here is how the directory structure is laid out:

```text
lib/
├── core/
│   ├── di/                 # Dependency Injection initialization (GetIt + Injectable)
│   ├── extensions/         # Context, string, number utility shortcuts
│   ├── network/            # Type-safe ApiResult, exceptions, and Dio factory
│   ├── routing/            # AutoRoute declarative configuration
│   ├── storage/            # Abstract Local Storage interfaces & implementations
│   ├── theme/              # Slate Color schemes, Light/Dark Material 3 Themes
│   └── widgets/            # Scalable, interactive shared UI widgets (animated buttons)
│
├── features/
│   └── auth/               # Sample Auth Feature (Clean Architecture demonstration)
│       ├── data/
│       │   ├── models/     # Raw serialization DTO models
│       │   └── repositories/# API calls & exception mappings
│       ├── domain/
│       │   ├── entities/   # Raw Business entities (free of package dependencies)
│       │   └── repositories/# Repository contracts
│       └── presentation/
│           ├── providers/  # Riverpod notifier state machines
│           └── screens/    # Visually premium glassmorphic UI views
│
└── main.dart               # Master Bootstrap & Application entrypoint
```

---

## 🛠️ Stack & Dependencies

| Tool Category | Package | Description |
|---|---|---|
| **State Management** | `flutter_riverpod` + `riverpod_annotation` | Code-generated, type-safe, reactive state orchestration. |
| **Dependency Injection** | `get_it` + `injectable` | Automatic compile-time dependency graphs. |
| **Routing** | `auto_route` | Declarative, compile-time routing with route arguments. |
| **Networking** | `dio` + `retrofit` | Type-safe REST client, robust interceptors, error mappings. |
| **Parsing** | `json_annotation` + `json_serializable` | Auto-generated standard JSON parsing. |
| **Lints & Style** | `flutter_lints` + `riverpod_lint` | Strong code rules to keep codebases uniform. |

---

## ⚡ Developer Workflow (How to build on this Boilerplate)

### 1. Adding a New Feature (e.g. `product`)
1. Create a new directory under `lib/features/product/`.
2. Model your layers:
   - **Domain**: Define a pure entity `lib/features/product/domain/entities/product.dart` and the repository contract `lib/features/product/domain/repositories/product_repository.dart`.
   - **Data**: Create the DTO `lib/features/product/data/models/product_dto.dart`, and repository implementation `lib/features/product/data/repositories/product_repository_impl.dart` annotated with `@LazySingleton(as: ProductRepository)`.
   - **Presentation**: Write the UI view under `screens/` and manage UI state with code-generated Riverpod notifiers under `providers/`.

### 2. Code Generation Commands
Every time you add annotations (`@riverpod`, `@JsonSerializable`, `@RestApi`, `@Injectable`), compile the generated code by running:

```bash
# Run once to compile all models, routers, injections and providers:
flutter pub run build_runner build --delete-conflicting-outputs

# Keep a daemon running to watch file changes and recompile automatically:
flutter pub run build_runner watch --delete-conflicting-outputs
```

---

## ✨ Premium UI & Interaction Elements Included
* **Haptic/Micro-Animated `PrimaryButton`**: Includes tactile `ScaleTransition` click responses that feel highly native.
* **Slate Light/Dark Theme Schemes**: A refined aesthetic using deep, slate-based dark palettes and crisp, modern light panels instead of basic browser defaults.
* **Context Extensions**: Quick syntactic shortcuts like `context.width`, `context.height`, `context.isDarkMode`, or `context.showSnackBar` to speed up UI assembly.
