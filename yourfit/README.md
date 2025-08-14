# YourFit - Personal Fitness Companion

A production-ready Flutter application for iOS and Android that helps users track their fitness journey with comprehensive features including workout planning, nutrition tracking, hydration monitoring, and progress visualization.

## 🚀 Features

### Core Functionality
- **Authentication & Profile Management**
  - Secure user registration and login
  - Comprehensive fitness profile setup
  - JWT-based authentication with secure storage
  
- **Dashboard**
  - Real-time overview of daily progress
  - Quick access to all features
  - Today's workout summary
  - Nutrition and hydration status

- **Workout Management**
  - Browse exercise library with 100+ exercises
  - Create custom workout plans
  - Track workout sessions with sets, reps, and weights
  - Rest timer between sets
  - Personal records tracking

- **Nutrition Tracking**
  - Extensive food database
  - Custom food creation with barcode scanning support
  - Daily meal logging (Breakfast, Lunch, Dinner, Snacks)
  - Macro tracking (Calories, Protein, Carbs, Fat)
  - Weekly nutrition charts

- **Hydration Monitoring**
  - Quick water intake logging
  - Daily hydration goals
  - 7-day trend visualization
  - Customizable reminders

- **Progress Tracking**
  - Body metrics logging (weight, body fat, measurements)
  - Progress charts and visualizations
  - CSV export functionality
  - Goal setting and tracking

- **Settings & Notifications**
  - Profile management
  - Unit preferences (Metric/Imperial)
  - Hydration reminder scheduling
  - Dark/Light theme support
  - Data management

## 🛠 Technology Stack

### Frontend
- **Flutter** (Stable channel)
- **Dart** 3.5+
- **Material Design 3** with responsive theming

### State Management & Architecture
- **Riverpod** for state management
- **Repository Pattern** for data layer abstraction
- **Freezed** for immutable data models
- **go_router** for navigation with route guards

### Networking & Storage
- **Dio** for HTTP requests with interceptors
- **flutter_secure_storage** for JWT token storage
- **Hive** for offline caching and mock data

### Additional Libraries
- **fl_chart** for data visualization
- **flutter_local_notifications** for reminders
- **intl** for internationalization
- **reactive_forms** for form handling
- **json_serializable** for JSON parsing

## 📱 Prerequisites

- Flutter SDK 3.24.0 or higher
- Dart SDK 3.5.0 or higher
- Android Studio / Xcode for mobile development
- VS Code or Android Studio with Flutter plugins

## 🔧 Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd yourfit
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Generate code files**
```bash
dart run build_runner build --delete-conflicting-outputs
```

## 🏃‍♂️ Running the App

### Mock Mode (Offline - No Backend Required)
Perfect for development and testing without a backend server:

```bash
flutter run --dart-define=USE_MOCK=true
```

### Production Mode (With Railway API)
Connect to the production backend:

```bash
flutter run --dart-define=API_BASE_URL=https://yourfitsaas-production.up.railway.app --dart-define=USE_MOCK=false
```

### Custom Backend
Use your own backend server:

```bash
flutter run --dart-define=API_BASE_URL=http://localhost:3000 --dart-define=USE_MOCK=false
```

## 🏗 Project Structure

```
yourfit/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── bootstrap.dart             # Dependency injection setup
│   ├── env/                      # Environment configuration
│   ├── theme/                    # App theming
│   ├── routing/                  # Navigation configuration
│   ├── common/                   # Shared utilities
│   │   ├── widgets/              # Reusable widgets
│   │   ├── utils/                # Validators and helpers
│   │   └── extensions/           # Dart extensions
│   ├── dio/                      # HTTP client configuration
│   ├── services/                 # App services
│   │   ├── notifications/        # Local notifications
│   │   └── persistence/          # Hive storage
│   └── features/                 # Feature modules
│       ├── auth/                 # Authentication
│       ├── dashboard/            # Home dashboard
│       ├── hydration/            # Water tracking
│       ├── nutrition/            # Food tracking
│       ├── workouts/             # Exercise management
│       ├── progress/             # Body metrics
│       └── settings/             # App settings
├── assets/                       # Static assets
│   ├── data/                     # Mock JSON data
│   ├── images/                   # Image assets
│   └── fonts/                    # Custom fonts
├── test/                         # Test files
└── pubspec.yaml                  # Dependencies

```

## 🌐 API Endpoints

The app integrates with a REST API hosted at `https://yourfitsaas-production.up.railway.app`. Key endpoints include:

### Authentication
- `POST /api/auth/signup` - User registration
- `POST /api/auth/login` - User login
- `POST /api/auth/forgot-password` - Password reset request
- `POST /api/auth/reset-password` - Password reset confirmation

### User Profile
- `GET /api/user/profile` - Get user profile
- `GET /api/user/profile-status` - Check profile completion
- `POST /api/user/setup` - Setup fitness profile

### Features
- Hydration tracking endpoints
- Nutrition and meal logging
- Workout planning and session tracking
- Progress metrics recording

## 🧪 Testing

Run unit and widget tests:

```bash
flutter test
```

Run specific test file:

```bash
flutter test test/unit/validators_test.dart
```

## 📦 Building for Production

### Android (APK)
```bash
flutter build apk --dart-define=API_BASE_URL=https://yourfitsaas-production.up.railway.app --dart-define=USE_MOCK=false
```

### Android (App Bundle)
```bash
flutter build appbundle --dart-define=API_BASE_URL=https://yourfitsaas-production.up.railway.app --dart-define=USE_MOCK=false
```

### iOS
```bash
flutter build ios --dart-define=API_BASE_URL=https://yourfitsaas-production.up.railway.app --dart-define=USE_MOCK=false
```

## 🔐 Environment Variables

Create a `.env` file based on `.env.example`:

```env
API_BASE_URL=https://yourfitsaas-production.up.railway.app
USE_MOCK=false
```

## 🎨 Theming

The app supports both light and dark themes with Material 3 design:

- **Light Theme**: Clean, modern interface with purple accent
- **Dark Theme**: Eye-friendly dark mode
- **Responsive**: Adapts to different screen sizes
- **Custom Fonts**: Poppins font family for better readability

## 📱 Platform-Specific Setup

### Android
- Minimum SDK: 21 (Android 5.0)
- Target SDK: 34 (Android 14)
- Notifications require permission on Android 13+

### iOS
- Minimum iOS version: 12.0
- Notifications require user permission
- Add necessary permissions to Info.plist

## 🔄 Mock Mode Features

When running with `USE_MOCK=true`:
- No network calls required
- Data stored locally using Hive
- Includes seed data for:
  - Exercise library (10+ exercises)
  - Food database (10+ foods)
  - Sample workouts
  - Demo user profiles
- Perfect for:
  - Offline development
  - UI/UX testing
  - Demo purposes
  - CI/CD pipelines

## 🚦 CI/CD Ready

The app is designed for continuous integration:
- No Firebase/Supabase dependencies in mock mode
- Runs completely offline with mock data
- Suitable for automated testing
- Docker-friendly setup

## 📈 Performance Optimizations

- Lazy loading of features
- Image caching
- Efficient state management
- Minimal rebuilds with Riverpod
- Debounced search inputs
- Pagination for large lists

## 🔒 Security Features

- JWT tokens stored securely
- Automatic token refresh
- 401 interceptor for session management
- Input validation on all forms
- Secure password requirements
- Data encryption for sensitive storage

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License.

## 🆘 Support

For issues, questions, or suggestions:
- Open an issue in the repository
- Contact the development team
- Check the documentation

## 🎯 Roadmap

- [ ] Social features (friend challenges)
- [ ] AI-powered workout recommendations
- [ ] Meal photo recognition
- [ ] Wearable device integration
- [ ] Video exercise demonstrations
- [ ] Offline workout videos
- [ ] Multi-language support

---

**Built with ❤️ using Flutter**
