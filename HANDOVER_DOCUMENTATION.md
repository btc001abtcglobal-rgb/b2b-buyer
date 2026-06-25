# B2B Buyer Application – Complete Handover Documentation

Welcome to the **B2B Buyer Application** project! This document serves as a comprehensive, A–Z handover guide designed specifically for developers joining the team. It covers the application's architecture, folder layout, data flow, screen details, configuration, and step-by-step guides for running, maintaining, and adding features to the application.

---

## 1. Project Overview

### What the Application Does
The **B2B Buyer Application** is a specialized mobile marketplace platform designed for business-to-business (B2B) procurement. Unlike consumer-oriented (B2C) e-commerce applications, this app facilitates large-scale transactions, wholesale inquiries, requests for quotations (RFQs), and supplier relationship management.

### Business Purpose & Problems Solved
*   **Procurement Complexity:** B2B procurement involves negotiations, bulk pricing, minimum order quantities (MOQ), and customized specifications. This app streamlines these interactions.
*   **Supplier Trust:** Provides direct access to certified, reviewed sellers, their catalogs, and credentials.
*   **RFQ Management:** Allows buyers to create detailed RFQs (both single product and bulk), receive responses from sellers, and negotiate terms.
*   **Communication:** Features real-time, context-aware chat (e.g., product-based chats, RFQ thread chats) to finalize details.
*   **Market Insights:** Offers analytics on response times, price comparisons, and inquiry volumes.

### Platform Support
*   **Android & iOS:** Primary deployment targets (optimized for mobile screen sizes).
*   **Web & Desktop:** Supported via Flutter's cross-platform capabilities for administrative and back-office operations.

---

## 2. Flutter Architecture Used

The application is structured using **Clean Architecture** combined with **Feature-based folders** in the presentation layer. It separates concerns into distinct layers, ensuring that the business logic remains independent of the UI framework, databases, or network connections.

```
┌────────────────────────────────────────────────────────┐
│                   PRESENTATION LAYER                   │
│      (Screens, Widgets, Riverpod State Providers)      │
└───────────────────────────┬────────────────────────────┘
                            │ (Uses Use Cases)
                            ▼
┌────────────────────────────────────────────────────────┐
│                      DOMAIN LAYER                      │
│     (Business Entities, Use Cases, Repositories)      │
└───────────────────────────▲────────────────────────────┘
                            │ (Implements Repositories)
                            ▼
┌────────────────────────────────────────────────────────┐
│                       DATA LAYER                       │
│    (Models, Remote Data Sources, Repo Implementations) │
└────────────────────────────────────────────────────────┘
```

### Layer Responsibilities
1.  **Presentation Layer (`lib/presentation/`):** Contains the UI code (Screens and Widgets) and manages state using **Riverpod** providers. This layer only knows about the *Domain Layer* to execute business logic via use cases or repository interfaces.
2.  **Domain Layer (`lib/domain/`):** The core of the application. It is completely independent of external libraries.
    *   **Entities:** Core business data structures (e.g., [ProductEntity](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/domain/entities/product_entity.dart)).
    *   **Use Cases:** Specific business actions (e.g., `GetProductDetails`, `SubmitRfq`).
    *   **Repositories:** Abstract interfaces defining what data operations are possible.
3.  **Data Layer (`lib/data/`):** Handles retrieving and saving data.
    *   **Models:** Data Transfer Objects (DTOs) that handle JSON serialization/deserialization.
    *   **Remote/Local Data Sources:** Interfaces to external APIs (via Dio) or local databases (SharedPreferences, Hive).
    *   **Repository Implementations:** Implements the domain repository interfaces, coordinating data retrieval from remote and local caches.

---

## 3. Complete Folder Structure Analysis

The project root contains standard configuration files, and all source code is located within `lib/`.

```
lib/
├── main.dart                 # Application entry point
├── app.dart                  # Core MaterialApp widget & configuration
├── bootstrap.dart            # Handles system orientation and early initialization
├── config/                   # Global configuration, theme, endpoints, and constants
├── core/                     # App-wide services, network layer, error wrappers
├── data/                     # Data layer (remote requests, DB models, repositories)
├── domain/                   # Business logic layer (entities, repository contracts)
├── presentation/             # UI layer grouped by functional feature modules
├── routes/                   # Navigation definitions and routing system
├── di/                       # Dependency injection configurations
└── utils/                    # Global utilities, validation, and extensions
```

### Folder Breakdown & Dependencies

| Folder Path | Purpose | Key Files | Dependencies / Depends On |
|:---|:---|:---|:---|
| [`lib/config/`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/config) | Manages global styles, API endpoints, constants, and feature flags. | `app_config.dart`, `app_colors.dart`, `api_endpoints.dart`, `app_theme.dart` | *Independent* |
| [`lib/core/`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/core) | Houses the network client, custom errors, shared widgets, and base services. | `network/dio_client.dart`, `errors/failure.dart`, `services/secure_storage_service.dart` | `lib/config/` |
| [`lib/domain/`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/domain) | Defines core business entities and abstract interfaces. | `entities/product_entity.dart`, `repositories/product_repository.dart` | *Independent* (only standard Dart/third-party logic packages like `equatable`) |
| [`lib/data/`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/data) | Fetches data from network APIs and local cache, converting JSON to models. | `datasources/product_remote_ds.dart`, `models/product/product_model.dart`, `repositories_impl/product_repository_impl.dart` | `lib/domain/`, `lib/core/` |
| [`lib/presentation/`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/presentation) | UI screens, layouts, tabs, and local widgets, organized by feature. | `home/screens/buyer_home_dashboard.dart`, `chat/screens/chat_screen.dart` | `lib/domain/`, `lib/config/`, `lib/routes/` |
| [`lib/routes/`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/routes) | Manages app-wide route registration and page transition animations. | `route_names.dart`, `app_routes.dart`, `route_generator.dart` | `lib/presentation/` |
| [`lib/di/`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/di) | Wireframes dependency injection configurations using Riverpod. | `providers.dart`, `repository_providers.dart`, `service_providers.dart` | `lib/data/`, `lib/domain/` |
| [`lib/utils/`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/utils) | Helper functions for text validation, dates, and file picking. | `validators.dart`, `debouncer.dart`, `extensions.dart` | *Independent* |

---

## 4. Application Startup Flow

When the user launches the application, the setup sequence is executed synchronously as follows:

```
[main()]
   │
   ▼
[bootstrap()] ──► 1. Ensure Flutter bindings initialized
   │              2. Lock orientation to Portrait mode
   │              3. Initialize AppConfig (loads API URLs, Logging toggles)
   │              4. Initialize LocalStorageService (SharedPreferences cache setup)
   │              5. Initialize SecureStorageService (iOS KeyChain/Android Keystore setup)
   ▼
[runApp()] ──► Wraps App in ProviderScope (Riverpod root)
   │
   ▼
[App Widget] ──► Configures MaterialApp (Theming, Localization delegates, Routes)
   │
   ▼
[Splash Screen] ──► Checks local login persistence. If authenticated, route to Dashboard;
                    else, route to Login/Language selection.
```

---

## 5. Navigation & Routing Flow

Routing is centralized in [`lib/routes/`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/routes) and uses a standard `onGenerateRoute` mechanism via the [`RouteGenerator`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/routes/route_generator.dart) class. This keeps navigation decoupled from specific screens.

### Core Route Registry Table (Sample)

| Route Name | Target Screen | Purpose | Access Permission |
|:---|:---|:---|:---|
| `/` | `SplashScreen` | Checks session tokens, displays loading animation. | Public |
| `/language_selection` | `LanguageSelectionScreen` | Lets user pick Tamil, Hindi, or English. | Public |
| `/login` | `LoginScreen` | Mobile/Email input & password login. | Public |
| `/otp_verification` | `OtpVerificationScreen` | Verifies registration/forgot password tokens. | Public |
| `/buyer_home_dashboard`| `BuyerHomeDashboard` | Tabbed wrapper holding Home, Categories, AI, etc. | Protected (Auth required) |
| `/product_detail` | `ProductDetailScreen` | Displays specs, MOQ, and seller profiles. | Protected (Auth required) |
| `/create_enquiry` | `CreateEnquiryScreen` | Allows buyer to fill specification forms for RFQ. | Protected (Auth required) |
| `/chat_inbox` | `ChatInboxScreen` | Lists message threads between buyer and suppliers. | Protected (Auth required) |

---

## 6. Screen-by-Screen Analysis

The presentation layer is modularized. Here are the core screens that drive the buyer app:

### 1. Buyer Home Dashboard (`lib/presentation/home/screens/buyer_home_dashboard.dart`)
*   **Purpose:** The central workspace layout. It manages tab navigation (Discover/Home, Categories, AI Assistant, Products, and Profile) and contains an application Drawer for quick utility links.
*   **UI Structure:** Custom scaffold with an `AppBar`, sliding drawer, tab container body, and a floating custom bottom navigation bar.
*   **Business Logic:** Handles tab index switching and routing triggers.
*   **API Calls:** Relies on data loading triggered by nested tabs.

### 2. AI Assistant Screen (`lib/presentation/ai/screens/ai_assistant_screen.dart`)
*   **Purpose:** Connects buyers to an intelligent agent that parses natural language inputs (e.g., "Find me suppliers who sell high-grade copper wires under $2/kg").
*   **UI Structure:** Chatbubble style dialog layout, text input field, and list container.
*   **State Handling:** Keeps local lists of prompt/response interactions.

### 3. Product Detail Screen (`lib/presentation/product/screens/product_detail_screen.dart`)
*   **Purpose:** Comprehensive detail sheet showcasing pricing scales, minimum order quantities (MOQ), images, technical specifications, and links to the seller's storefront.
*   **Navigation:** Navigates to `CreateEnquiryScreen`, `CompareProductsScreen`, and `ProductMediaScreen`.

### 4. Create Enquiry Screen (`lib/presentation/enquiry/screens/create_enquiry_screen.dart`)
*   **Purpose:** Form submission portal where buyers configure RFQs (specifying expected delivery dates, volume, standard compliance, target pricing).
*   **Form Validation:** Built using validators to ensure all mandatory procurement fields are completed.

---

## 7. Widget Architecture

Custom components are shared across features to enforce unified design languages:

### Reusable UI Widgets (`lib/core/widgets/`)
*   [`AppButton`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/core/widgets/app_button.dart): A customizable button supporting gradients, disabled states, load states, and border radius customizations.
*   [`AppTextField`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/core/widgets/app_textfield.dart): Manages standard styling, helper hints, visibility toggles for passwords, and error indicators.
*   [`AppDropdown`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/core/widgets/app_dropdown.dart): A themed selection menu for choosing units (e.g., kilograms, metric tons, pieces).
*   [`EmptyStateWidget`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/core/widgets/empty_state_widget.dart): Generic view used for blank screens (e.g., no active enquiries, empty chats).

---

## 8. State Management Analysis

We use **Riverpod** for application-wide state management. Riverpod provides compile-time safety and does not depend on the Flutter context tree, allowing providers to be clean, testable, and isolated.

### State Flow Diagram

```
[User Action in UI]
       │
       ▼
[Riverpod Notifier] ──► [Calls Use Case / Repository]
       │                          │
       │                          ▼
       │                    [API Response]
       ▼                          │
[State Update (AsyncValue)] ◄─────┘
       │
       ▼
[UI Rebuilds automatically]
```

### Key Provider Categories
*   **StateNotifierProvider / AsyncNotifierProvider:** Used for complex state objects that change over time (e.g., loading products list, auth states).
*   **FutureProvider:** Fetching static/cached data like configurations or seller details.

---

## 9. API Architecture

The application uses **Dio** wrapped in a custom client [`DioClient`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/core/network/dio_client.dart) to manage HTTP calls, timeouts, base URLs, and global error hooks.

### Core Interceptors
1.  [`ApiInterceptors`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/core/network/api_interceptors.dart): Injects mandatory headers (Content-Type, X-API-Key) and standard telemetry payloads.
2.  [`AuthInterceptor`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/core/network/auth_interceptor.dart): Attaches the Bearer token retrieved from secure storage to every protected API request.
3.  [`RetryInterceptor`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/core/network/retry_interceptor.dart): Automatically retries failed requests under specific scenarios (e.g., transient network dropouts).

---

## 10. Model Architecture

Models extend Domain Entities and are located under `lib/data/models/`. They handle JSON translation layer utilities using Freezed and JsonSerializable.

### Relationship Example: Product Model & Entity
*   [`ProductEntity`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/domain/entities/product_entity.dart): Standard Dart class with basic properties (`id`, `name`, `price`, `moq`, `unit`). It has no knowledge of JSON or remote serialization.
*   `ProductModel`: Implements `ProductEntity`. It defines `fromJson()` and `toJson()` methods. This boundary protects domain business logic from changes in API JSON schemas.

---

## 11. Firebase Integration

Firebase handles notifications and telemetry:
*   **Firebase Messaging (FCM):** Used to receive pushes when sellers respond to enquiries, send messages, or update orders.
*   **Security Policies:** Auth-based claims protect endpoints and file uploads.

---

## 12. Local Storage

The app stores data locally using two distinct storage mechanisms:
1.  **SharedPreferences (`LocalStorageService`):** Ideal for non-sensitive key-value pairs (e.g., selected app theme, language preferences, walkthrough configurations).
2.  **FlutterSecureStorage (`SecureStorageService`):** Stores encrypted sensitive variables (e.g., authentication JWTs, user login identifiers) protected by Keychain (iOS) and Keystore (Android).

---

## 13. Authentication Flow

The system runs on password-based / OTP validation flows:

```
[User Login Request]
       │
       ▼
[Verify credentials via AuthRemoteDataSource]
       │
       ▼
[Receive Authentication Tokens (Access & Refresh JWT)]
       │
       ▼
[Save Tokens Encrypted in SecureStorageService]
       │
       ▼
[Configure AuthInterceptor headers & Update User State]
       │
       ▼
[Redirect to BuyerHomeDashboard]
```

*   **Logout Flow:** Clears encrypted records in `SecureStorageService`, resets Riverpod providers, and routes back to the `LoginScreen`.

---

## 14. Theme & UI System

Visual systems are managed globally to ensure visual consistency:
*   **AppColors (`lib/config/app_colors.dart`):** Centralizes colors. Uses clean Blue primary scales (`0xFF2563EB`) and Neutral greys.
*   **AppTextStyles (`lib/config/app_text_styles.dart`):** System text configurations using specific weights, letter spacing, and line heights.
*   **AppTheme (`lib/config/app_theme.dart`):** Packages styles into standard Flutter `ThemeData` blocks for both light and dark display modes.

---

## 15. Dependency Injection

Dependency Injection is managed natively using **Riverpod Providers** as the service locator:
*   Data Sources and repositories are exposed via Providers.
*   Example: `productRepositoryProvider` depends on `productRemoteDataSourceProvider` and resolves dependencies automatically.

---

## 16. Utility & Helper Files

The [`lib/utils/`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/utils) directory contains general utilities:
*   `validators.dart`: Email regex checks, password complexity validations, and phone number checks.
*   `debouncer.dart`: Limits API search requests while a user is typing in a search bar.
*   `extensions.dart`: Custom shortcuts (e.g., formatting raw numbers as currency strings, capitalizing strings).

---

## 17. Form Handling & Validation

Form validation uses custom controllers and validators:
*   Text inputs are linked to `TextEditingController` instances.
*   Submit actions trigger validation checks across all fields. If validation fails, error messages are rendered below the respective `AppTextField` widgets.

---

## 18. Feature-by-Feature Breakdown

### 1. Authentication Module
*   **Flow:** Splash → Language Selection → Login/Register → Profile Setup.
*   **Edge Cases:** Expired verification tokens, network timeouts during registration.

### 2. Search & Discovery
*   **Flow:** Search Bar input → Debounced Query → Advanced Filters (MOQ, Price, Location) → Search Results.
*   **Optimization:** Debouncing inputs reduces server API load.

### 3. Enquiry (RFQ) System
*   **Flow:** Add to Enquiry → Fill RFQ Details → Confirmation → Responses Tracker.
*   **State:** Real-time updates track whether a seller has viewed, accepted, or countered an RFQ.

---

## 19. Data Flow Diagram

This diagram outlines a typical data flow through the application:

```
[UI Screen] (e.g., ProductListingScreen)
   │
   ▼ (Listens to)
[Riverpod Notifier] (e.g., ProductNotifier)
   │
   ▼ (Invokes)
[Use Case] (e.g., GetProductsListUseCase)
   │
   ▼ (Queries)
[Repository Contract] (e.g., ProductRepository)
   │
   ▼ (Implements)
[Repository Implementation] (e.g., ProductRepositoryImpl)
   │
   ▼ (Fetches)
[Remote Data Source] (e.g., ProductRemoteDataSource using Dio)
   │
   ▼ (Parses)
[JSON Response] ──► [ProductModel] ──► [ProductEntity] ──► [Riverpod State] ──► [UI Refresh]
```

---

## 20. Important Files Junior Must Learn First

For new developers onboarding to this project, review these files in order to understand how the codebase is structured:

1.  [`lib/bootstrap.dart`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/bootstrap.dart): Entry configurations, storage initializations.
2.  [`lib/app.dart`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/app.dart): Central routing definitions and localizations.
3.  [`lib/routes/route_generator.dart`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/routes/route_generator.dart): Details screen arguments and navigation targets.
4.  [`lib/core/network/dio_client.dart`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/core/network/dio_client.dart): Explains how HTTP headers and retry mechanisms are structured.
5.  [`lib/domain/entities/product_entity.dart`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/domain/entities/product_entity.dart): Base business data structure.

---

## 21. Common Bugs & Fixes

*   **API Connection Timeouts:** Check server environments in `app_config.dart`. Ensure the target API URL is accessible from your simulator or device.
*   **Invalid State Rebuilds:** If you see `setState() or markNeedsBuild() called during build`, verify that you are not triggering state changes directly inside build methods. Use `ref.read` or scheduling wrappers.
*   **JSON Serialization Errors:** If parsing fails, run `flutter pub run build_runner build` to regenerate models and check for type mismatches (e.g., `double` instead of `int` in JSON).

---

## 22. How to Run the Project

### Environment Setup
Verify you have the required Flutter version installed:
```bash
flutter doctor
```

### Install Dependencies
Fetch all required pub packages:
```bash
flutter pub get
```

### Generate Code
Generate models and serialization helper code:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Run the App
Launch the application on an emulator or connected device:
```bash
# Default Dev env
flutter run

# Environment-specific runs
flutter run --dart-define=ENV=dev
flutter run --dart-define=ENV=staging
flutter run --dart-define=ENV=prod
```

### Build Releases
```bash
# Android APK
flutter build apk --release

# iOS App Bundle
flutter build ios
```

---

## 23. Environment Configuration

The application uses different configuration presets defined in [`lib/config/app_config.dart`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/lib/config/app_config.dart):
*   `AppEnvironment.dev`: Connects to dev APIs with logging enabled.
*   `AppEnvironment.qa`: QA validation environment.
*   `AppEnvironment.staging`: Staging server matching production configurations.
*   `AppEnvironment.prod`: Production environment with logging disabled for security.

---

## 24. How to Add a New Feature

Follow this step-by-step workflow to add new modules:

### Step 1: Define the Business Entity
Create the domain model in `lib/domain/entities/`. Ensure it extends `Equatable` for comparison safety.

### Step 2: Declare the Repository Contract
Create an abstract repository class in `lib/domain/repositories/` specifying the required data operations.

### Step 3: Create Use Cases
Implement business actions in `lib/domain/usecases/` that depend on the repository interface.

### Step 4: Implement Remote Data Sources & Models
Create the JSON model and Remote Data Source API client in `lib/data/` (using the HTTP client).

### Step 5: Implement the Repository
Create the concrete repository class in `lib/data/repositories_impl/` to resolve local cache and API logic.

### Step 6: Set Up State Providers
Create Riverpod providers in `lib/di/` or within feature folders to expose states to the UI.

### Step 7: Build UI Screens & Register Routes
Create the screen layout, add input forms, perform validation, and register the screen in `app_routes.dart` and `route_generator.dart`.

---

## 25. Security Notes

*   **Sensitive Data:** Never write API keys or raw user passwords to standard logs.
*   **Token Security:** Always store authentication tokens in `SecureStorageService` (Keychain/Keystore). Never store them in standard SharedPreferences.
*   **Network Security:** All API endpoints must run over HTTPS. Production builds have logging disabled to prevent token leakage in system consoles.

---

## 26. Performance Optimization Notes

*   **Const Constructors:** Use `const` widgets wherever possible to prevent unnecessary rebuilds.
*   **Lazy Loading lists:** Render infinite lists using `ListView.builder` to dynamically construct items as they scroll into view.
*   **Image Caching:** Use `CachedNetworkImage` to cache remote supplier images locally, reducing bandwidth consumption.
*   **State Updates:** Use Riverpod's `select` parameter to listen only to the specific properties of a model that change, avoiding screen-wide updates.

---

## 27. Dependency Analysis

The primary third-party packages in [`pubspec.yaml`](file:///Users/btc001a/Downloads/Flutter/b2b_buyer/pubspec.yaml) include:

*   **flutter_riverpod:** Core state management provider.
*   **dio:** Network client used to manage HTTP connections, timeouts, headers, and interceptors.
*   **shared_preferences & flutter_secure_storage:** Handle local data persistence and secure token storage.
*   **freezed_annotation & json_annotation:** Support JSON code generation.
*   **cached_network_image:** Caches remote supplier and product images.
*   **shimmer & lottie:** Visual loading and animation assets.

---

## 28. Handover Notes for Junior Developers

### Code Standards
*   Follow clean coding standards and the design specifications set in `analysis_options.yaml`.
*   Prefix private members with underscores (`_`).
*   Ensure all custom widgets are isolated and stateless unless they manage local UI states (e.g., tabs, form validation states).

### Do's and Don'ts
*   **Do:** Run code generation (`build_runner`) whenever you modify models or entities.
*   **Do:** Write readable comments explaining *why* a particular workaround or logic is used.
*   **Don't:** Import presentation files into the domain or data layers. Clean architecture flows inwards, never outwards.
*   **Don't:** Hardcode colors or typography styles. Always import them from `AppColors` and `AppTextStyles`.

---

## 29. Junior Developer 7-Day Learning Plan

Follow this 7-day roadmap to get up to speed with the codebase:

*   **Day 1: Folder Layout & Clean Architecture**
    *   Study the project structure. Read this handover guide and understand the boundary lines between layers.
*   **Day 2: Navigation & Routing**
    *   Examine how pages are registered and arguments are passed in `route_generator.dart`.
*   **Day 3: Networking & APIs**
    *   Understand how `DioClient` makes API requests, attaches tokens, and handles errors.
*   **Day 4: Riverpod State Management**
    *   Learn how Riverpod providers propagate updates to UI screens.
*   **Day 5: Forms & Validators**
    *   Build a simple form screen using `AppTextField` and validators.
*   **Day 6: Complete Features Walkthrough**
    *   Trace a full feature request flow (e.g., from UI tap, through Riverpod, down to data source and back).
*   **Day 7: First Task Implementation**
    *   Pick a minor bug or add a simple new field to an entity to practice compiling and running the app.
