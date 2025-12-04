# Manga Reader

[中文](README.md)

A generic manga reader application built with Flutter.

## Features

- 🏠 **Home** - Browse popular, new, and recommended manga
- 📚 **Library** - Manage favorites and reading history
- 🔍 **Search** - Search manga by title, tags, and filters
- 📖 **Reader** - Multiple reading modes (vertical, horizontal, webtoon)
- ⬇️ **Downloads** - Download chapters for offline reading
- 👤 **Account** - Login, favorites sync, and avatar customization
- 🌙 **Theme** - Light/Dark mode support
- 🌐 **i18n** - Multi-language support (English, Chinese)

## Getting Started

### Prerequisites

- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0

### Configuration

Before running the app, configure your API server URL:

**Option 1: Environment Variable (Recommended)**

```bash
flutter run --dart-define=API_BASE_URL=https://your-api-server.com
```

**Option 2: Direct Modification**

Edit `lib/core/network/dio_provider.dart` and set your API URL:

```dart
const String apiBaseUrl = 'https://your-api-server.com';
```

### Installation

```bash
# Get dependencies
flutter pub get

# Generate code (freezed, json_serializable, etc.)
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

### Build

```bash
# Android APK
flutter build apk --release --dart-define=API_BASE_URL=https://your-api-server.com

# iOS
flutter build ios --release --dart-define=API_BASE_URL=https://your-api-server.com
```

## Project Structure

```
lib/
├── core/
│   ├── network/        # API client, models, Dio configuration
│   ├── storage/        # Local storage, preferences
│   ├── router/         # Navigation routes
│   └── theme/          # App theming
├── features/
│   ├── home/           # Home screen, search
│   ├── library/        # Library, favorites
│   ├── manga_details/  # Manga detail page
│   ├── reader/         # Chapter reader
│   ├── download/       # Download manager
│   ├── auth/           # Authentication
│   └── settings/       # App settings
└── l10n/               # Localization
```

## API Requirements

This app requires a compatible backend API implementing the following endpoints:

- `GET /api/manga` - List manga with pagination
- `GET /api/manga/{id}` - Get manga details
- `GET /api/manga/{id}/chapters` - Get chapters
- `GET /api/chapters/{id}` - Get chapter images
- `POST /api/auth/login` - User login
- `POST /api/auth/register` - User registration
- `GET /api/user/favorites` - Get user favorites
- `POST /api/favorites/{mangaId}` - Add to favorites
- `DELETE /api/favorites/{mangaId}` - Remove from favorites

## Disclaimer

This project is an open-source manga reader client that only provides the technical implementation for reading functionality. **It does not provide, store, or host any manga content.**

- All content displayed in the app comes from third-party servers configured by the user
- Users are responsible for ensuring the legality of accessed content and complying with local laws
- The developers are not responsible for any content accessed through this application
- This project is intended for learning and technical research purposes only

By using this software, you acknowledge that you have read and agree to these terms. If you do not agree, please do not use this software.

## License

This project is for educational and personal use only.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.
