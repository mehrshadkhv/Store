[English](README.md) | [فارسی](README.fa.md)

# Store

![Flutter](https://img.shields.io/badge/Flutter-3.50-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%3E%3D2.17.1-0175C2?logo=dart&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green.svg)

A Persian-language shoe store mobile app built with Flutter. It fetches products and branch locations from a REST API, supports instant light and dark theme switching, includes an in-memory shopping basket, and plots physical store branches on Google Maps.

## Screenshots

| Home (Light) | Home (Dark) | Product Details | Add to Basket |
| :---: | :---: | :---: | :---: |
| <img src="screenshots/Home_Screen.png" width="200" alt="Home Screen Light Mode" /> | <img src="screenshots/Dark_Mode.png" width="200" alt="Home Screen Dark Mode" /> | <img src="screenshots/Description_Screen.png" width="200" alt="Product Description Screen" /> | <img src="screenshots/Description_Screen(2).png" width="200" alt="Add to Basket Feedback" /> |

| Shopping Basket | Branches Map | Sign In | Splash Screen |
| :---: | :---: | :---: | :---: |
| <img src="screenshots/Shopping_Basket_Page(1).png" width="200" alt="Shopping Basket Screen" /> | <img src="screenshots/Branches_Screen(1).png" width="200" alt="Store Branches Google Map" /> | <img src="screenshots/SignIn_Screen.png" width="200" alt="Sign In Screen" /> | <img src="screenshots/Splash_Screen.png" width="200" alt="Splash Screen" /> |

## Key Features

- **Product Catalog Grid:** Fetches shoe listings (`products_list.json`) with UTF-8 Persian decoding and displays them in a two-column card grid with fallback icons when an image cannot load.
- **Light and Dark Mode:** Toggles the app theme on the fly from the center-docked Floating Action Button without rebuilding app navigation state.
- **Product Details:** Displays the full product photo, price, RTL Persian description, and an add-to-basket button with `SnackBar` confirmation.
- **Shopping Basket:** Lists added items with per-item quantity increment/decrement controls, item removal, and a checkout action bar.
- **Interactive Branches Map:** Loads store branch coordinates (`branches.json`) and places interactive `GoogleMap` markers across Iran with info windows showing each branch name and manager.
- **User Sign-In:** Submits username and password via an HTTP `POST` request, parses the JSON response, surfaces server messages in a `SnackBar`, and transitions to the store screen on success.
- **Custom Fonts and Transitions:** Ships with `Vazir` for Persian UI text and `Varela` for English display headers, along with custom slide and scale `PageRouteBuilder` transitions.

## Tech Stack & Architecture

### Directory Structure

The codebase under `lib/` follows a simple layer-first layout that separates models, shared in-memory data, full screens, and reusable widgets:

```text
lib/
├── main.dart                         # App entry point, MaterialApp, global darkNotifier
├── data/
│   └── shopping_basket_data.dart     # Singleton holding active shopping basket items
├── models/
│   ├── branch.dart                   # Branch coordinates, phone, and manager model
│   ├── login_response_model.dart     # Login API response model (result + message)
│   └── product.dart                  # Product model with image host normalization
├── pages/
│   ├── branches_page.dart            # Google Maps screen with store branch markers
│   ├── description_page.dart         # Product detail view and add-to-basket action
│   ├── login_page.dart               # Sign-in form and POST authentication request
│   ├── shopping_basket.dart          # Cart item list and checkout bar
│   └── store_mainmenu_page.dart      # Main product grid, AppBar actions, theme FAB
├── widgets/
│   ├── shop_bottom_navigator.dart    # Notched BottomAppBar and slide navigation
│   └── shopping_basket_item.dart     # Cart item card with quantity stepper and delete
└── examples/
    └── gang.dart                     # Standalone minimal Flutter widget example
```

### State Management

The app intentionally sticks to Flutter's built-in state tools rather than external state-management frameworks:

- **`ValueNotifier<bool>` + `ValueListenableBuilder`:** Drives global Light/Dark `ThemeMode` updates from `darkNotifier` in `lib/main.dart`.
- **Singleton (`ShoppingBasketData`):** Shares the in-memory `List<Product>` basket across `DescriptionPage` and `ShoppingBasket`.
- **`StatefulWidget` (`setState`):** Handles screen-local state such as fetched products, map markers, form controllers, and per-item quantities.

### Main Packages

| Package | Purpose |
| :--- | :--- |
| `http` (`^0.13.5`) | `GET` requests for products and branches, plus `POST` login requests |
| `google_maps_flutter` (`^2.2.3`) | Interactive map view and store branch markers |
| `material_ui` / `cupertino_ui` | Material and Cupertino UI widgets |
| `cupertino_icons` (`^1.0.2`) | iOS-style icon set |
| `flutter_map` (`^2.2.0`) | Included in `pubspec.yaml` for optional OpenStreetMap experimentation |
| `flutter_lints` (`^2.0.0`) | Static analysis lint rules (`analysis_options.yaml`) |

### Android Build Configuration

The Android module uses Flutter's declarative Gradle Kotlin DSL (`.kts`) with Gradle 9.5.0, Android Gradle Plugin 9.3.1, Kotlin 2.4.20, and Java 17 target compatibility.

## Getting Started

### Prerequisites

- Flutter SDK (tested on Flutter 3.50.0 / Dart 3.14.0; `pubspec.yaml` targets Dart `>=2.17.1 <3.0.0`)
- Android Studio or VS Code with Flutter and Dart plugins
- Java 17 or newer (for Android builds)
- An Android emulator, iOS simulator, or physical device

### Installation & Run

1. Clone the repository:

```bash
git clone https://github.com/mehrshadkhv/Store.git
cd Store
```

2. Install Flutter packages:

```bash
flutter pub get
```

3. *(Optional for Maps)* Configure your own Google Maps API key in `android/app/src/main/AndroidManifest.xml` under `com.google.android.geo.API_KEY` (and in `ios/Runner/AppDelegate.swift` if running on iOS).

4. Verify static analysis (no code generation or `build_runner` step is required):

```bash
flutter analyze
```

5. Run the application on a connected device or emulator:

```bash
flutter run
```

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
