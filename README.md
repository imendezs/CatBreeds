# Catbreeds

Cat breed explorer app built with Flutter. Consumes [The Cat API](https://thecatapi.com) to display breed information with images, origin, and detailed descriptions.

## Features

- **Breeds list** — Scrollable list of breed cards with image, name, origin and breed group
- **Search** — Filter breeds by name with debounced input and clear button
- **Breed detail** — Fetched on demand by id (`GET /breeds/:id`) with loading, error and retry states
- **Deep linking** — `/breeds/:id` routes work without prior list navigation
- **Adaptive layout** — Responsive grid columns and two-pane detail on wide screens
- **Error handling** — User-friendly messages for connectivity, timeout, 404 and malformed responses
- **Slide transitions** — iOS-style push/pop page transitions with parallax

## Tech Stack

| Category | Technology |
| --- | --- |
| Framework | Flutter >= 3.44.0 |
| State Management | Riverpod (flutter_riverpod) |
| Navigation | GoRouter |
| HTTP Client | Dio |
| Image Caching | cached_network_image |
| Testing | flutter_test + mocktail |
| API | The Cat API v1 |

## Architecture

The project follows **MVVM + Feature-First**, with SOLID principles as the foundation.

```mermaid
flowchart TD
    View[Pages & Widgets] --> ViewModel[ViewModels]
    ViewModel --> Repository[Repository]
    Repository --> Datasource[Datasource]
    Datasource --> API[The Cat API]
```

| Layer | Responsibility |
| --- | --- |
| **Pages** | Screen composition, rendering, navigation. No business logic |
| **ViewModels** | UI state, UI logic, search filtering. Call repository only |
| **Repository** | Thin wrapper around the datasource |
| **Datasource** | HTTP requests via Dio |

**Dependency rule:** features depend on `core/` and `shared/`, never the other way around. There is no domain layer, no use cases, no repository interfaces.

### Feature-First

Every business module lives under `features/` and is self-contained:

```
features/[feature]/
├── data/          # Models, datasource, repository
└── presentation/  # Pages, ViewModels, widgets
```

### Atomic Design

Shared widgets under `shared/widgets/` follow Atomic Design:

- `atoms/` — single-purpose widgets (loader, network image)
- `molecules/` — units combining atoms (stat card, search bar, error/empty states)
- Feature-specific widgets stay inside their feature folder

## Project Structure

```
lib/
├── core/                  # App-wide infrastructure
│   ├── config/            # AppConfig: API base URL + API key
│   ├── network/           # DioClient + AppError
│   ├── router/            # GoRouter routes + slide transitions
│   └── theme/             # Design system (colors, typography, spacing,
│                          #  sizes, border radius, breakpoints)
├── features/
│   ├── splash/            # Splash screen
│   ├── breeds/            # Breeds list + search
│   │   ├── data/
│   │   │   ├── models/
│   │   │   ├── datasources/
│   │   │   └── repositories/
│   │   └── presentation/
│   │       ├── viewmodels/
│   │       ├── pages/
│   │       └── widgets/
│   └── breed_detail/      # Breed detail fetched by id
│       └── presentation/
│           ├── viewmodels/
│           ├── pages/
│           └── widgets/
└── shared/
    └── widgets/
        ├── atoms/
        └── molecules/
```

## API

| Property | Value |
| --- | --- |
| Base URL | `https://api.thecatapi.com/v1` |
| Auth | Header `x-api-key` on every request |
| Breeds list | `GET /breeds` |
| Breed detail | `GET /breeds/{id}` |

Authentication is handled globally via a Dio interceptor in `DioClient`.
The API key is stored in `AppConfig` — a documented decision for this
demo project, not scattered across files.

## Design System

All UI constants live in `core/theme/`. Widgets never hardcode colors,
spacing, sizes, typography or border radius.

| Constant | Purpose |
| --- | --- |
| `AppColors` | Brand and semantic colors |
| `AppTextStyles` | Typography scale |
| `AppSpacing` | Padding and gap constants |
| `AppSizes` | Icon, button, image sizes |
| `AppBorderRadius` | Corner radius constants |
| `AppBreakpoints` | Responsive width breakpoints |
| `AppTheme` | Material 3 ThemeData |

## Requirements

- Flutter SDK >= 3.44.0
- Dart SDK >= 3.12.0
- Android SDK or iOS Xcode

## Getting Started

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run
```

## Testing

The project has 87 unit and widget tests covering user flows end to end:
list loading, search, navigation, deep links, error states, retry
recovery, and refetch on re-entry.

```bash
# Run the whole suite
flutter test

# Code analysis
flutter analyze

# Coverage report (LCOV)
flutter test --coverage
```

Current coverage: **~89% of lines**. Uncovered files are design-system
constants and runtime-only code (transitions, Dio client).

### Structure

```
test/
├── fixtures/             # Shared fakes (FakeBreedsRepository)
├── core/                 # Router constants
├── features/             # Mirrors lib/features
│   ├── breeds/           # Datasource, repository, viewmodel, page, card
│   ├── breed_detail/     # Page states, info panel
│   └── splash/
└── shared/widgets/       # Atoms and molecules
```

Data-layer tests use **mocktail** (`MockDio`) to stub HTTP responses and
verify calls. Widget tests inject `FakeBreedsRepository` through
`ProviderScope` overrides.

## License

This project is proprietary. All rights reserved.
