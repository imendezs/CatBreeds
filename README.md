# Catbreeds

Cat breed explorer app built with Flutter. Consumes [The Cat API](https://thecatapi.com) to display breed information with images, country of origin, intelligence ratings, and detailed descriptions.

## Screens

| Screen       | Description                                                                 |
|--------------|-----------------------------------------------------------------------------|
| Splash       | App logo with cat image, auto-navigates to breeds list                      |
| Breeds       | Scrollable list of cat breed cards. Searchable by breed name (English)      |
| Breed Detail | Sticky header image + scrollable panel with full breed information          |

## Tech Stack

| Category        | Technology                        |
|-----------------|-----------------------------------|
| Framework       | Flutter >= 3.44.0                 |
| State Management| Riverpod (flutter_riverpod)       |
| Navigation      | GoRouter                          |
| HTTP Client     | Dio                               |
| Image Caching   | cached_network_image              |
| API             | The Cat API v1                    |

## Architecture

The project follows **MVVM + Feature First** with SOLID principles as the foundation.

### MVVM

| Layer       | Responsibility                                              |
|-------------|-------------------------------------------------------------|
| **Model**   | Data models, HTTP datasource, repository                   |
| **View**    | Pages and Widgets — only render UI, delegate to ViewModel  |
| **ViewModel**| State, UI logic, search filtering, calls repository       |

### Feature First

Every business module is self-contained under `features/`:

```
features/[feature]/
├── data/          # Models, datasource, repository
└── presentation/  # Pages, ViewModels, widgets
```

There is **no domain layer** in this project. No use cases, no repository interfaces.

### SOLID

- **S** — Each class has a single responsibility
- **O** — New behavior is added via extension, not modification
- **L** — No class violates substitutability
- **I** — Interfaces are lean and focused
- **D** — Dependencies are injected via Riverpod providers

## Project Structure

```
lib/
├── core/
│   ├── config/        ← AppConfig: API base URL + API key
│   ├── network/       ← DioClient: configured Dio instance with x-api-key interceptor
│   ├── router/        ← AppRouter: GoRouter setup + route name constants
│   └── theme/         ← Design system: AppColors, AppTextStyles, AppSpacing,
│                         AppSizes, AppBorderRadius, AppTheme
├── features/
│   ├── splash/
│   │   └── presentation/
│   │       └── pages/
│   │           └── splash_page.dart
│   ├── breeds/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── breed_model.dart
│   │   │   ├── datasources/
│   │   │   │   └── breeds_remote_datasource.dart
│   │   │   └── repositories/
│   │   │       └── breeds_repository.dart
│   │   └── presentation/
│   │       ├── viewmodels/
│   │       │   └── breeds_viewmodel.dart
│   │       ├── pages/
│   │       │   └── breeds_page.dart
│   │       └── widgets/
│   │           └── breed_card.dart
│   └── breed_detail/
│       └── presentation/
│           ├── pages/
│           │   └── breed_detail_page.dart
│           └── widgets/
│               └── breed_info_panel.dart
└── shared/
    └── widgets/
        ├── app_error_widget.dart
        └── app_loading_widget.dart
```

## API

| Property    | Value                                   |
|-------------|-----------------------------------------|
| Base URL    | `https://api.thecatapi.com/v1`          |
| Auth        | Header `x-api-key` on every request    |
| Breeds      | `GET /breeds`                           |
| Images      | Included in breed response (`image.url`)|

Authentication is handled globally via a Dio interceptor in `DioClient`.
The API key is stored in `AppConfig` — do not scatter it across files.

## Design System

All UI constants live in `core/theme/`. Never hardcode values in widgets.

| Constant         | File                    | Purpose                      |
|------------------|-------------------------|------------------------------|
| `AppColors`      | `app_colors.dart`       | Brand and semantic colors    |
| `AppTextStyles`  | `app_text_styles.dart`  | Typography scale             |
| `AppSpacing`     | `app_spacing.dart`      | Padding and gap constants    |
| `AppSizes`       | `app_sizes.dart`        | Icon, button, image sizes    |
| `AppBorderRadius`| `app_border_radius.dart`| Corner radius constants      |
| `AppTheme`       | `app_theme.dart`        | MaterialApp ThemeData        |

## Getting Started

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run

# Analyze code
flutter analyze

# Run tests
flutter test

# Clean build
flutter clean && flutter pub get
```

## Requirements

- Flutter SDK >= 3.44.0
- Dart SDK >= 3.12.0
- Android SDK or iOS Xcode
