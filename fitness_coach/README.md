# Fitness Coach App

A production-ready fitness coaching app built with Flutter, featuring workout tracking, personalized plans, and offline support.

## 🚀 Features

- **Authentication**: Secure email/password authentication with token management
- **Dashboard**: Quick overview of today's plan, weekly stats, and quick actions
- **Workouts**: Browse, filter, and start workouts with exercise tracking
- **Plans**: Create and manage weekly workout plans
- **Offline Support**: SQLite caching for offline access with sync queue
- **Settings**: Configurable API endpoint, theme preferences, and units
- **Mock API**: Local Node.js server for development and testing

## 📱 Tech Stack

- **Flutter 3.x** with Material 3 design
- **Riverpod** for state management
- **GoRouter** for navigation with auth guards
- **Dio** for HTTP networking with interceptors
- **SQLite** for local data persistence
- **Freezed** for immutable models
- **Node.js/Express** mock API server

## 🛠️ Prerequisites

- **macOS** (for iOS/macOS development)
- **VS Code** with Flutter extension
- **Flutter SDK** 3.x or later
- **Node.js** 18.x or later
- **Xcode** (for iOS development)

## 📦 Quick Setup

1. **Clone the repository**
   ```bash
   cd fitness_coach
   ```

2. **Install dependencies and generate code**
   ```bash
   make setup
   ```
   
   This will:
   - Install Flutter dependencies
   - Generate code (freezed models, json serialization)
   - Install Node.js dependencies for the mock server

## 🏃‍♂️ Running the App

### Start the mock API server (Terminal 1)
```bash
make server
```
The server will run on `http://localhost:3000/api`

### Run the Flutter app (Terminal 2)

**For macOS:**
```bash
make run-macos
```

**For iOS Simulator:**
```bash
make run-ios
```

**For Chrome (Web):**
```bash
make run-web
```

## 📝 Default Credentials

For quick testing with the mock API:
- **Email**: `test@example.com`
- **Password**: Any password (mock doesn't validate)

Or register a new account through the app.

## 🧪 Testing

Run all tests:
```bash
make test
```

Run analyzer:
```bash
make analyze
```

Format code:
```bash
make format
```

## 📁 Project Structure

```
fitness_coach/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── app_router.dart           # GoRouter configuration
│   ├── core/                     # Core utilities
│   │   ├── env/                  # Environment configuration
│   │   ├── networking/           # Dio client setup
│   │   ├── errors/               # Error handling
│   │   └── utils/                # Utility functions
│   ├── auth/                     # Authentication module
│   │   ├── data/                 # API and repository
│   │   ├── domain/               # User models
│   │   └── presentation/         # Auth screens
│   ├── workouts/                 # Workouts module
│   │   ├── data/                 # API, repository, local DB
│   │   ├── domain/               # Workout models
│   │   └── presentation/         # Workout screens
│   ├── plans/                    # Plans module
│   ├── profile/                  # Profile & settings
│   └── home/                     # Dashboard
├── server/                       # Mock API server
│   ├── index.js                  # Express server
│   ├── package.json              # Node dependencies
│   └── data/seed.json           # Mock data
├── test/                         # Unit and widget tests
├── assets/                       # Images and fonts
├── .env                          # Environment variables
└── Makefile                      # Build commands
```

## 🔧 Configuration

### API Base URL

The app uses environment variables for API configuration:

1. **Default**: Set in `.env` file
2. **Runtime Override**: Change in Settings screen
3. **Priority**: Runtime override > .env > default

### Environment Setup

Create/edit `.env` file:
```
API_BASE_URL=http://localhost:3000/api
```

For production/Railway deployment:
```
API_BASE_URL=https://your-app.railway.app/api
```

## 🚀 Deployment

### Flutter App

**iOS:**
```bash
flutter build ios --release
```

**macOS:**
```bash
flutter build macos --release
```

**Android:**
```bash
flutter build apk --release
```

### Backend (Railway)

The mock API is ready for Railway deployment:

1. Push to GitHub
2. Connect to Railway
3. Deploy the `server/` directory
4. Update `API_BASE_URL` in the app

## 📱 Features Roadmap

- [x] Authentication (Login/Register/Logout)
- [x] Onboarding flow
- [x] Dashboard with stats
- [x] Basic workout list
- [x] Settings with API configuration
- [x] Offline support structure
- [ ] Workout player with timer
- [ ] Exercise logging
- [ ] Plan editor
- [ ] Progress tracking
- [ ] Social features
- [ ] Apple Health integration

## 🛠️ Available Commands

```bash
make help       # Show all available commands
make setup      # Complete setup
make get        # Install Flutter dependencies
make build      # Generate code with build_runner
make run        # Run app on default device
make server     # Start mock API server
make test       # Run tests
make analyze    # Run analyzer
make format     # Format code
make clean      # Clean build artifacts
```

## 🐛 Troubleshooting

### Flutter not found
Export Flutter to PATH:
```bash
export PATH="$PATH:/path/to/flutter/bin"
```

### iOS build issues
```bash
cd ios && pod install
```

### Clean rebuild
```bash
make clean
make setup
```

### Port 3000 in use
Change port in `server/index.js`:
```javascript
const PORT = process.env.PORT || 3001;
```

## 📄 License

MIT License - feel free to use for your projects!

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

---

Built with ❤️ using Flutter and Node.js
