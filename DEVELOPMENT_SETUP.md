# REC-Connect Development Setup Guide

This guide will help you set up the development environment and run the REC-Connect project locally.

## Prerequisites

Before you begin, ensure you have the following installed on your system:

### Required Software
1. **Flutter SDK** (>=2.16.2)
   - Download from: https://flutter.dev/docs/get-started/install
   - Add Flutter to your system PATH

2. **Android Studio** or **VS Code**
   - Android Studio: https://developer.android.com/studio
   - VS Code with Flutter extension: https://code.visualstudio.com/

3. **Git** (for version control)
   - Download from: https://git-scm.com/downloads

### Firebase Setup
1. Create a Firebase project at https://console.firebase.google.com/
2. Enable Authentication and Firestore Database
3. Download `google-services.json` for Android
4. Configure Firebase for your platform

## Installation Steps

### 1. Clone/Download Project
```bash
# If using Git
git clone [your-repo-url]
cd REC-Connect-CourseProject

# Or download and extract the ZIP file
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Firebase Configuration
1. Place your `google-services.json` file in `android/app/`
2. Update `lib/firebase_options.dart` with your Firebase configuration
3. Ensure Firebase project has the following enabled:
   - Authentication (Email/Password)
   - Cloud Firestore
   - Firebase Storage (optional)

### 4. Verify Installation
```bash
flutter doctor
```
Fix any issues reported by Flutter Doctor.

### 5. Run the Application
```bash
# For debug mode
flutter run

# For release mode
flutter run --release
```

## Project Structure

```
REC-Connect-CourseProject/
├── lib/
│   ├── components/          # Reusable UI components
│   ├── models/             # Data models
│   ├── screens/            # Application screens
│   ├── services/           # Business logic layer
│   ├── constants.dart      # App constants
│   ├── firebase_options.dart
│   └── main.dart          # Entry point
├── android/                # Android-specific files
├── assets/                 # Images and other assets
├── fonts/                  # Custom fonts
└── pubspec.yaml           # Dependencies and configuration
```

## Available Scripts

```bash
# Get dependencies
flutter pub get

# Run the app
flutter run

# Build APK
flutter build apk

# Build for iOS
flutter build ios

# Run tests (when implemented)
flutter test

# Generate launcher icons
flutter pub run flutter_launcher_icons:main
```

## Firebase Collections Structure

The app uses the following Firestore collections:

### Events Collection
```
events/
├── {eventId}
    ├── title: string
    ├── description: string
    ├── dateTime: timestamp
    ├── location: string
    ├── imageUrl: string (optional)
    └── createdBy: string
```

### Users Collection (automatically created by Firebase Auth)
```
users/
├── {userId}
    ├── email: string
    ├── role: string ("admin" | "user")
    └── createdAt: timestamp
```

## Admin Setup

To set up an admin user:

1. Create a user account through the app
2. In Firebase Console, go to Authentication > Users
3. Find your user and note the UID
4. In Firestore, create/update the user document:
   ```
   users/{your-uid}/
   ├── email: "your-email@example.com"
   ├── role: "admin"
   └── createdAt: [current timestamp]
   ```

## Troubleshooting

### Common Issues

1. **"Target of URI doesn't exist" errors**
   - Run `flutter pub get` to install dependencies

2. **Firebase configuration issues**
   - Ensure `google-services.json` is in the correct location
   - Check that Firebase project is properly set up

3. **Build errors on Android**
   - Update Android SDK and build tools
   - Check `android/app/build.gradle` for correct configurations

4. **iOS build issues**
   - Ensure Xcode is installed and up to date
   - Run `cd ios && pod install` if using CocoaPods

### Performance Tips

1. **Development Mode**
   - Use `flutter run` for hot reload during development
   - Enable Flutter Inspector for UI debugging

2. **Release Mode**
   - Use `flutter run --release` for performance testing
   - Build APK with `flutter build apk --release`

## Testing

### Manual Testing Checklist
- [ ] User can register and login
- [ ] Home screen displays events correctly
- [ ] Admin can add/delete events
- [ ] Navigation works between screens
- [ ] Real-time updates work
- [ ] Error states are handled properly

### Device Testing
Test on different devices and screen sizes:
- [ ] Phone (Android/iOS)
- [ ] Tablet (if applicable)
- [ ] Different screen resolutions

## Deployment

### Android APK
```bash
flutter build apk --release
```
APK will be generated in `build/app/outputs/flutter-apk/`

### iOS App Store
```bash
flutter build ios --release
```
Follow iOS deployment guidelines for App Store submission.

## Support and Resources

- **Flutter Documentation:** https://flutter.dev/docs
- **Firebase Documentation:** https://firebase.google.com/docs
- **Dart Documentation:** https://dart.dev/guides
- **Material Design:** https://material.io/design

## Course Project Notes

This project demonstrates the following concepts learned in the Mobile Application Development course:

1. **Flutter Framework Basics**
   - Widgets and widget tree
   - State management
   - Navigation and routing

2. **Backend Integration**
   - Firebase services
   - Real-time databases
   - Authentication systems

3. **Mobile App Architecture**
   - Separation of concerns
   - Service layer pattern
   - Error handling

4. **UI/UX Design**
   - Material Design principles
   - Responsive layouts
   - User feedback mechanisms

---

**Note:** This setup guide is part of the course project documentation and includes all necessary steps for development environment setup.

For any issues or questions, refer to the official documentation or course materials.
