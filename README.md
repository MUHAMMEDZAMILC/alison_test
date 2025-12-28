# alison_test

A Flutter project for Alison Test.

## Getting Started

Follow these instructions to get the project up and running on your local machine for development and testing purposes.

### Prerequisites

Before you begin, ensure you have the following installed:
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Version ^3.10.4)
- [Dart SDK](https://dart.dev/get-dart)
- Android Studio / VS Code with Flutter extensions
- A connected device or emulator

### Installation

1.  **Clone the repository:**
    ```bash
    git clone <repository-url>
    cd alison_test
    ```

2.  **Environment Configuration:**
    This project uses `flutter_dotenv` for environment variables. Ensure you have a `.env` file in the root directory.
    ```bash
    touch .env
    ```
    *(Note: Add your specific environment keys such as BASE_URL, API_KEY etc. to this file.)*

3.  **Get dependencies:**
    ```bash
    flutter pub get
    ```

### Running the App

To run the application in debug mode, use:

```bash
flutter run
```

### Build Instructions

#### Android
To build an APK:
```bash
flutter build apk --release
```

#### iOS
To build an IPA:
```bash
flutter build ios --release
```

## Built With

- [Flutter](https://flutter.dev/) - The framework used.
- [Provider](https://pub.dev/packages/provider) - State management.
- [Dio](https://pub.dev/packages/dio) - HTTP client.
- [Google Fonts](https://pub.dev/packages/google_fonts) - Typography.
- [Flutter Dotenv](https://pub.dev/packages/flutter_dotenv) - Environment configuration.

## Assets and Fonts
- Custom fonts: **Lufga**
- SVG support: `flutter_svg`
- Image assets: `assets/images/`
- SVG assets: `assets/svg/`
