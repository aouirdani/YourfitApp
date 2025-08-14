# YourFit (Flutter)

YourFit is a production-ready Flutter app for iOS and Android that tracks workouts, nutrition, hydration, and body metrics. It supports live REST API mode against an Express server on Railway, and a fully offline MOCK mode powered by Hive seed data.

## Prerequisites
- Flutter SDK: 3.22+ (stable)
- Dart: 3.3+
- Xcode (for iOS) / Android Studio + SDK (for Android)

## Architecture & Tech
- State management: Riverpod (flutter_riverpod)
- Navigation: go_router with route guards
- HTTP: dio with interceptors (auth header, 401 handling, logging)
- Storage: flutter_secure_storage (JWT) + Hive (cache + mock)
- Data: Repository pattern (interfaces + RestApi impl + Mock impl)
- Serialization: freezed + json_serializable
- Theming: Material 3 (light/dark)
- Charts: fl_chart
- Notifications: flutter_local_notifications + timezone
- Intl: intl for date and number formatting

## Environment Variables (dart-define)
- `API_BASE_URL` (default: `https://yourfitsaas-production.up.railway.app`)
- `USE_MOCK` (default: `false`)

### .env.example
```
# Example values for reference (use flutter --dart-define to set at runtime)
API_BASE_URL=https://yourfitsaas-production.up.railway.app
USE_MOCK=false
```

## Run (MOCK mode)
```
flutter pub get
flutter run --dart-define=USE_MOCK=true
```

## Run (against Railway API)
```
flutter pub get
flutter run \
  --dart-define=API_BASE_URL=https://yourfitsaas-production.up.railway.app \
  --dart-define=USE_MOCK=false
```

## Build Release
- Android (AAB):
```
flutter build appbundle \
  --dart-define=API_BASE_URL=https://yourfitsaas-production.up.railway.app \
  --dart-define=USE_MOCK=false
```

- iOS (Archive): open the Xcode workspace from `ios/` and archive after running:
```
flutter build ios \
  --dart-define=API_BASE_URL=https://yourfitsaas-production.up.railway.app \
  --dart-define=USE_MOCK=false
```

## Notifications Setup
- iOS: Add notification permissions to `Info.plist` and enable Push Notifications capability (for local notifications, permissions only).
- Android: Notification channel is created on bootstrap. Ensure target/compile SDK 34+.

## Project Structure
```
lib/
  bootstrap.dart
  env/app_env.dart
  main.dart
  theme/app_theme.dart
  routing/app_router.dart
  common/
    widgets/
    utils/validators.dart
    extensions/
  dio/dio_client.dart
  services/notifications/local_notifications.dart
  persistence/hive_boxes.dart
  features/
    auth/
    onboarding/
    dashboard/
    hydration/
    nutrition/
    workouts/
    progress/
    settings/
assets/
  icons/
  images/
```

## Switching Repository Implementations
- Set `USE_MOCK=true` to switch all repositories to Hive-backed mock implementations with seeded JSON.
- Set `USE_MOCK=false` to use REST API repositories backed by `dio` with authorization interceptors.

## Tests
- Run all:
```
flutter test
```

Includes 10+ unit/widget tests for repositories (mock), controllers logic, and key widgets (login, dashboard, hydration, nutrition totals, workouts session).

## Error Handling
- Clean snackbar/dialog messages on failures, including server text when available.
- 401 responses trigger sign-out and redirect to login.

## About
- YourFit is designed for performance and reliability with Riverpod, go_router, and a layered architecture.
