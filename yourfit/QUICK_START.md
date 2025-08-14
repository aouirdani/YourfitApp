# YourFit - Quick Start Guide

## 🚀 Immediate Setup & Run

### 1. Install Dependencies
```bash
cd /workspace/yourfit
export PATH="$PATH:/workspace/flutter/bin"
flutter pub get
```

### 2. Generate Code Files (Required for Freezed models)
```bash
dart run build_runner build --delete-conflicting-outputs
```

### 3. Run the App in Mock Mode (No Backend Required)
```bash
# For mobile development (requires emulator/device)
flutter run --dart-define=USE_MOCK=true

# For web development (runs in browser)
flutter run -d chrome --dart-define=USE_MOCK=true

# For web server mode (headless)
flutter run -d web-server --dart-define=USE_MOCK=true --web-port=8080
```

## 📱 App Features Available

### In Mock Mode
✅ Complete authentication flow (any email/password works)
✅ Profile setup wizard
✅ Dashboard with sample data
✅ All navigation working
✅ Local data persistence with Hive
✅ Sample exercises and foods data
✅ Fully functional offline

### With Backend API
When connected to `https://yourfitsaas-production.up.railway.app`:
- Real user authentication
- Server-side data persistence
- Multi-device sync
- Real-time updates

## 🧪 Running Tests
```bash
# Run all tests
flutter test

# Run specific test
flutter test test/unit/validators_test.dart
```

## 📂 Project Structure Highlights

```
yourfit/
├── lib/
│   ├── main.dart              # Entry point
│   ├── bootstrap.dart          # DI setup
│   ├── env/app_env.dart        # Environment config
│   ├── routing/app_router.dart # Navigation
│   └── features/               # All app features
├── assets/
│   └── data/                   # Mock JSON data
└── test/                       # Unit & widget tests
```

## 🎯 Key Files to Explore

1. **lib/main.dart** - App initialization
2. **lib/routing/app_router.dart** - Navigation setup with guards
3. **lib/features/auth/presentation/login_page.dart** - Login UI
4. **lib/features/dashboard/presentation/dashboard_page.dart** - Home screen
5. **lib/common/utils/validators.dart** - Form validation logic

## 🔧 Common Commands

```bash
# Clean build
flutter clean && flutter pub get

# Analyze code
flutter analyze

# Format code
dart format lib/

# Build for production
flutter build apk --dart-define=USE_MOCK=false
flutter build ios --dart-define=USE_MOCK=false
```

## 🐛 Troubleshooting

### If build_runner fails:
```bash
flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

### If app doesn't run:
1. Ensure Flutter is installed: `flutter doctor`
2. Check dependencies: `flutter pub deps`
3. Verify mock mode: `--dart-define=USE_MOCK=true`

## 📝 Notes

- The app is fully functional in mock mode without any backend
- All data in mock mode is stored locally using Hive
- The UI is responsive and supports both light/dark themes
- Navigation includes route guards for authentication
- Form validation is comprehensive with custom validators

## 🎨 Customization

To modify the app:
1. Update theme in `lib/theme/app_theme.dart`
2. Add new features in `lib/features/`
3. Modify routes in `lib/routing/app_router.dart`
4. Update mock data in `assets/data/`

---

**Ready to run!** Use the commands above to start the app immediately.