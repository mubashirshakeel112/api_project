# 🛒 Product Explorer - Flutter BLoC Architecture

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev/)
[![BLoC](https://img.shields.io/badge/State%20Management-BLoC-blue?style=for-the-badge)](https://pub.dev/packages/flutter_bloc)

A modern, robust Flutter application demonstrating **Clean Architecture** and **BLoC State Management**. This project fetches real-time data from the [DummyJSON API](https://dummyjson.com/) and features a complete authentication flow, product pagination, and dynamic theme switching.

---

## 📽️ Features

- 🔐 **Authentication**: Secure login and logout flow with state persistence.
- 📦 **Product Catalog**: Dynamic fetching of products with advanced pagination (infinite scroll).
- 🌓 **Dynamic Theming**: Seamless toggling between Light and Dark modes using `ThemeCubit`.
- 🧩 **Modular Design**: Highly reusable widgets and a scalable structure.
- 🚀 **Performance Optimized**: Efficient state updates using `Equatable`.

---

## 🏗️ Architecture & Structure

This project follows a **layered architecture** inspired by Clean Architecture principles, ensuring separation of concerns and maintainability.

### 📁 Full Folder Structure

```text
lib/
|
├── base/                   # Core app logic
|       app_view.dart       # Root widget and Bloc providers
|
├── constant/               # Global constants
|       endpoints.dart      # API base URL and endpoints
|
├── domain/                 # Business logic and Enterprise patterns
|   └── models/             # Data models (Auth, Products)
|           auth_data_model.dart
|           products_model.dart
|
├── infrastructure/         # Generic technical plumbing
|       api_exception.dart  # Custom error handling
|
├── presentation/           # UI Layer (organized by feature)
|   ├── home/               # Home module
|   |   |   home_view.dart
|   |   ├── bloc/           # Product BLoC unit
|   |   ├── cubit/          # Theme management
|   |   └── widgets/        # Home-specific widgets
|   |
|   ├── login/              # Login module
|   |   |   login_view.dart
|   |   └── bloc/           # Login BLoC unit
|   |
|   ├── profile/            # Profile module
|   |   └── bloc/           # Logout BLoC unit
|   |
|   └── splash/             # Splash module
|           splash_view.dart
|
├── repository/             # Data orchestration
|       login_repository.dart
|       products_repository.dart
|
├── services/               # Data sources & External interfaces
|       base_service.dart
|       login_service.dart
|       preferences_service.dart
|       products_service.dart
|
├── utilities/              # Shared helper classes
|       enums.dart          # Status enums
|
├── widgets/                # App-wide UI components
|        custom_textfield.dart
|
|   extension.dart          # Useful extensions (e.g., API status checks)
|   main.dart               # App entry point
|   route_generator.dart    # Centralized route management
```

---

## 💻 Tech Stack

- **Framework**: [Flutter](https://flutter.dev/)
- **State Management**: [flutter_bloc](https://pub.dev/packages/flutter_bloc)
- **Networking**: [http](https://pub.dev/packages/http)
- **Models**: [Equatable](https://pub.dev/packages/equatable) for efficient state comparison.
- **Storage**: [shared_preferences](https://pub.dev/packages/shared_preferences) for local settings.

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (v3.0+)
- Android Studio / VS Code

### Installation

1. **Clone the repository:**

   ```bash
   git clone https://github.com/your-username/api_project.git
   ```

2. **Navigate to the project directory:**

   ```bash
   cd api_project
   ```

3. **Install dependencies:**

   ```bash
   flutter pub get
   ```

4. **Run the application:**
   ```bash
   flutter run
   ```

---

## 🛠️ Implementation Details

### Pagination Logic

The pagination is implemented using a `ScrollController` in the `HomeView`, which triggers a `FetchProducts` event with `loadMore: true` when reaching the bottom threshold.

### Robust JSON Parsing

The application handles varied API responses gracefully. Enums are mapped safely to prevent crashes when the API returns unknown data categories.

---

## 📄 License

This project is for educational purposes. Feel free to use it as a reference for your own Flutter apps!
