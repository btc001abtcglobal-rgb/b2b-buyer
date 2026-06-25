# B2B Buyer Application

A comprehensive B2B buyer mobile application built with Flutter following Clean Architecture principles.

## 📋 Project Structure

```
lib/
├── main.dart                 # App entry point
├── app.dart                  # Main app widget
├── bootstrap.dart            # App initialization
│
├── config/                   # Configuration files
│   ├── env/                  # Environment configs (dev, qa, staging, prod)
│   ├── app_config.dart       # App configuration
│   ├── api_endpoints.dart    # API endpoint definitions
│   ├── app_constants.dart    # App constants
│   ├── app_colors.dart       # Color palette
│   ├── app_text_styles.dart  # Typography system
│   ├── app_theme.dart        # Theme configuration
│   └── feature_flags.dart    # Feature toggles
│
├── core/                     # Core functionality
│   ├── network/              # Network layer (Dio, interceptors)
│   ├── errors/               # Error handling (failures, exceptions)
│   ├── services/             # Core services (storage, notifications)
│   ├── widgets/              # Reusable widgets
│   └── usecase/              # Base use case class
│
├── data/                     # Data layer
│   ├── datasources/          # Remote data sources
│   ├── models/               # Data models
│   └── repositories_impl/    # Repository implementations
│
├── domain/                   # Domain layer
│   ├── entities/             # Business entities
│   ├── repositories/         # Repository interfaces
│   └── usecases/             # Business use cases
│
├── presentation/             # Presentation layer
│   ├── auth/                 # Authentication screens
│   ├── home/                 # Home & dashboard
│   ├── search/               # Search functionality
│   ├── product/              # Product screens
│   ├── seller/               # Seller screens
│   ├── enquiry/              # Enquiry management
│   ├── chat/                 # Chat functionality
│   ├── favorites/            # Saved items
│   ├── analytics/            # Analytics screens
│   ├── settings/             # Settings & profile
│   └── error/                # Error screens
│
├── routes/                   # Navigation
│   ├── route_names.dart      # Route constants
│   ├── app_routes.dart       # Route definitions
│   └── route_generator.dart  # Route generator
│
├── di/                       # Dependency injection
│   ├── providers.dart        # Riverpod providers
│   ├── repository_providers.dart
│   └── service_providers.dart
│
├── utils/                    # Utilities
│   ├── validators.dart       # Form validators
│   ├── date_utils.dart       # Date utilities
│   ├── file_picker_util.dart # File picker
│   ├── permission_util.dart  # Permissions
│   ├── debouncer.dart        # Debouncer
│   └── extensions.dart       # Dart extensions
│
└── l10n/                     # Localization
    ├── app_en.arb            # English
    ├── app_ta.arb            # Tamil
    └── app_hi.arb            # Hindi
```

## 🏗️ Architecture

This project follows **Clean Architecture** principles with three main layers:

### 1. Presentation Layer
- **Screens**: UI components
- **Providers**: State management using Riverpod
- **Widgets**: Reusable UI components

### 2. Domain Layer
- **Entities**: Business models
- **Repositories**: Abstract repository interfaces
- **Use Cases**: Business logic

### 3. Data Layer
- **Models**: Data transfer objects
- **Data Sources**: API clients
- **Repository Implementations**: Concrete repository implementations

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code
- Xcode (for iOS development)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd b2b_buyer
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   # Development
   flutter run

   # Specific environment
   flutter run --dart-define=ENV=dev
   flutter run --dart-define=ENV=qa
   flutter run --dart-define=ENV=staging
   flutter run --dart-define=ENV=prod
   ```

## 🔧 Configuration

### Environment Setup

The app supports multiple environments:
- **Development** (`dev.env`)
- **QA** (`qa.env`)
- **Staging** (`staging.env`)
- **Production** (`prod.env`)

Configure environment variables in `lib/config/env/` files.

### API Configuration

Update API endpoints in `lib/config/api_endpoints.dart`.

### Feature Flags

Enable/disable features in `lib/config/feature_flags.dart`.

## 📦 Key Dependencies

- **State Management**: Riverpod
- **Networking**: Dio
- **Local Storage**: SharedPreferences, FlutterSecureStorage, Hive
- **Functional Programming**: Dartz
- **Code Generation**: Freezed, JsonSerializable
- **UI**: CachedNetworkImage, Shimmer, Lottie

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# View coverage report
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

## 📱 Features

### Authentication
- Phone/Email login
- OTP verification
- Profile setup
- Multi-language support

### Product Discovery
- Category browsing
- Advanced search & filters
- Product comparison
- Trending products

### Seller Management
- Seller profiles
- Seller catalog
- Reviews & ratings
- Certifications

### Enquiry System
- Create enquiries
- Bulk RFQ
- Track responses
- Enquiry timeline

### Chat
- Real-time messaging
- Product-based chat
- Media sharing
- Quick templates

### Analytics
- Enquiry activity
- Response time tracking
- Price comparison
- Market insights

## 🌍 Localization

Supported languages:
- English (en)
- Tamil (ta)
- Hindi (hi)

Add translations in `lib/l10n/app_*.arb` files.

## 📝 Code Generation

```bash
# Watch for changes and auto-generate
flutter pub run build_runner watch

# One-time generation
flutter pub run build_runner build --delete-conflicting-outputs
```

## 🎨 Design System

- **Colors**: Defined in `app_colors.dart`
- **Typography**: Defined in `app_text_styles.dart`
- **Theme**: Configured in `app_theme.dart`

## 🔐 Security

- Secure token storage using FlutterSecureStorage
- API key management
- SSL pinning (optional)
- Biometric authentication (optional)

## 📄 License

This project is proprietary and confidential.

## 👥 Contributors

- Development Team

## 📞 Support

For support, email support@b2bbuyer.com

---

**Note**: This is a template structure. Implement the placeholder files with actual business logic as needed.
