# WhatsApp UI Clone

A Flutter-based WhatsApp interface clone with comprehensive features including permission handling, contact management, notifications, theme customization, and user registration.

## Features

### Core UI
- **Chats Screen** - List of conversations with unread message badges
- **Status Screen** - User status updates with camera integration
- **Calls Screen** - Call history with video/voice indicators
- **Settings Screen** - User profile and app configuration

### Functionality
- **User Registration** - Name and phone number registration on first launch
- **Contact Integration** - Fetch and search device contacts
- **Permission Handling** - Runtime permissions for:
  - Contacts
  - Camera
  - Microphone
  - Storage/Photos
- **Notifications** - Local notifications for messages and calls
- **Theme Customization** - RGB color picker for custom app themes
- **Persistent Storage** - User data and preferences saved locally

## Tech Stack
- Flutter & Dart
- permission_handler - Runtime permissions
- contacts_service - Device contact access
- flutter_local_notifications - Push notifications
- flutter_colorpicker - Theme color customization
- shared_preferences - Local data persistence

## Setup

1. Install dependencies:
```bash
flutter pub get
```

2. Run the app:
```bash
flutter run
```

## Permissions

### Android (AndroidManifest.xml)
- INTERNET
- CAMERA
- RECORD_AUDIO
- READ_CONTACTS
- WRITE_CONTACTS
- READ_EXTERNAL_STORAGE
- WRITE_EXTERNAL_STORAGE
- READ_MEDIA_IMAGES
- READ_MEDIA_VIDEO

### iOS (Info.plist)
- NSCameraUsageDescription
- NSMicrophoneUsageDescription
- NSPhotoLibraryUsageDescription
- NSPhotoLibraryAddUsageDescription
- NSContactsUsageDescription

## Project Structure
```
lib/
├── main.dart
├── models/
│   ├── chat_model.dart
│   ├── status_model.dart
│   └── call_model.dart
├── screens/
│   ├── home_screen.dart
│   ├── chats_screen.dart
│   ├── status_screen.dart
│   ├── calls_screen.dart
│   ├── contacts_screen.dart
│   ├── settings_screen.dart
│   └── register_screen.dart
├── services/
│   ├── auth_service.dart
│   ├── contact_service.dart
│   ├── notification_service.dart
│   └── theme_service.dart
├── utils/
│   └── permission_handler.dart
└── widgets/
    └── permission_dialog.dart
```

## Features Demo

### Registration Flow
- First-time users enter name and phone number
- Data persisted locally
- Auto-navigate to home screen

### Contact Selection
- Tap FAB to open contacts
- Search functionality
- Permission request if not granted

### Theme Customization
- Navigate to Settings
- Tap "Theme Color"
- Pick any RGB color
- Theme updates instantly

### Notifications
- Automatic initialization on app start
- Message notifications
- Call notifications

## Color Scheme
- Primary: #075E54 (WhatsApp Green)
- Accent: #25D366 (Light Green)
- Customizable via Settings

## Notes
- This is a UI clone (frontend only)
- No backend integration
- Sample data for demonstration
- Permissions handled gracefully with user dialogs
