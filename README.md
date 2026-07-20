# 🇨🇲 Recipe Cameroon

A Flutter mobile app for discovering, cooking, and sharing authentic Cameroonian recipes — from Ndolé and Eru to Achu and Poulet DG.

> 🚧 **Work in progress** — the splash screen and authentication flow are built; recipe features are coming next.

## Features

### Available now
- ✨ Animated splash screen
- 🔐 Full authentication UI:
  - Login & registration
  - Google Sign-In
  - OTP verification
  - Forgot / reset password

### Planned
- 🍲 Browse and search Cameroonian recipes
- ❤️ Save favorites
- 📸 Share your own recipes with photos
- 🔔 Push notifications

## Tech Stack

| Concern | Solution |
|---|---|
| State management | [flutter_bloc](https://pub.dev/packages/flutter_bloc) + [equatable](https://pub.dev/packages/equatable) |
| Navigation | [auto_route](https://pub.dev/packages/auto_route) with custom page transitions |
| Dependency injection | [get_it](https://pub.dev/packages/get_it) + [injectable](https://pub.dev/packages/injectable) |
| Networking | [dio](https://pub.dev/packages/dio) |
| Backend services | Firebase (Core, Cloud Messaging) |
| Responsive UI | [flutter_screenutil_plus](https://pub.dev/packages/flutter_screenutil_plus) |
| Asset codegen | [flutter_gen](https://pub.dev/packages/flutter_gen) |
| Animations | [Lottie](https://pub.dev/packages/lottie) + [flutter_animate](https://pub.dev/packages/flutter_animate) |
| Typography | Inter font family |

## Project Structure

The app follows a **feature-first architecture** with a shared core layer:

```
lib/
├── core/
│   ├── constants/      # Colors, sizes
│   ├── locator/        # Dependency injection setup (get_it + injectable)
│   ├── navigation/     # Routes and page transitions (auto_route)
│   ├── network/        # Dio API client
│   ├── theme/          # App theme and typography
│   ├── utils/          # Validators, extensions, error handling
│   └── widgets/        # Reusable widgets (inputs, etc.)
├── features/
│   ├── splash/         # Splash screen
│   └── auth/           # Login, registration, OTP, password reset
├── gen/                # Generated asset references (flutter_gen)
└── main.dart
```

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart ^3.12.2)
- A configured Firebase project (for Firebase Core & Messaging)

### Setup

1. **Clone the repository**

   ```sh
   git clone https://github.com/mugri-ndeh/recipe_cameroon.git
   cd recipe_cameroon
   ```

2. **Install dependencies**

   ```sh
   flutter pub get
   ```

3. **Run code generation** (routes, DI, assets)

   ```sh
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**

   ```sh
   flutter run
   ```

### Development tips

- Re-run `build_runner` after adding routes, injectable services, or assets. Use watch mode while developing:

  ```sh
  dart run build_runner watch --delete-conflicting-outputs
  ```

- Reference assets through the generated `Assets` class (`lib/gen/assets.gen.dart`) instead of raw path strings.

## Contributing

Contributions are welcome! Feel free to open an issue or submit a pull request.

1. Fork the repo
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes
4. Push and open a pull request
