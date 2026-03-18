# Mesook Mobile

A Flutter project designed for learning and production use, following best practices.

## Project Structure

```
lib/
├── config/
│   └── environment.dart          # Environment configurations
├── main.dart                     # App entry point with error handling
├── models/                       # Data models
├── providers/                    # State management with Provider
│   └── counter_provider.dart
├── screens/                      # Screen widgets
│   └── home_screen.dart
├── services/                     # API and business logic services
│   └── api_service.dart
└── widgets/                      # Reusable widgets
```

## Production-Grade Features

- **State Management**: Provider for scalable state management
- **Error Handling**: Global error catching with logging
- **Logging**: Structured logging with Logger package
- **API Integration**: Http client with error handling
- **Environment Config**: Environment-specific configurations
- **Dependency Injection**: Provider for service injection
- **Clean Architecture**: Separation of concerns (providers, services, models)
- **Testing**: Unit tests with proper mocking setup

## Dependencies

- `provider`: State management
- `logger`: Logging utility
- `http`: HTTP client for API calls

## Getting Started

1. Ensure Flutter is installed: `flutter --version`
2. Install dependencies: `flutter pub get`
3. Run the app: `flutter run`
4. Run tests: `flutter test`
5. Analyze code: `flutter analyze`

## Firebase Authentication (Setup Required)

This project includes Firebase Auth integration, but requires Firebase configuration files to be present for each platform.

### Android
1. Create a Firebase project in the [Firebase Console](https://console.firebase.google.com/)
2. Add an Android app and download `google-services.json`
3. Place `google-services.json` in `android/app/`

### iOS/macOS
1. Add an iOS app in Firebase and download `GoogleService-Info.plist`
2. Place it in `ios/Runner/` and `macos/Runner/` as required

### Web
1. Add a Web app in Firebase and follow the configuration steps
2. Add the config options to `web/index.html` or use the FlutterFire CLI

### FlutterFire CLI (recommended)
Run:

```sh
flutterfire configure
```

Then rebuild the app.

## Environment Variables

Set environment variables for different builds:

- `API_URL`: API base URL (default: https://api.example.com)
- `PRODUCTION`: Boolean for production mode

## Best Practices Implemented

- **Separation of Concerns**: Clear folder structure
- **Const Constructors**: Performance optimization
- **Material Design 3**: Modern UI
- **Error Boundaries**: Global error handling
- **Dependency Injection**: Testable and maintainable code
- **Clean Code**: Readable and maintainable codebase

## Adding New Features

1. **State Management**: Add new providers in `lib/providers/`
2. **API Services**: Add services in `lib/services/`
3. **Models**: Define data models in `lib/models/`
4. **Screens**: Create new screens in `lib/screens/`
5. **Widgets**: Add reusable widgets in `lib/widgets/`

This codebase is production-ready and can be easily extended for real-world applications.
