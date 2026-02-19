# Treggo

Second-hand marketplace app for **Kosovo and the Balkan region**. List and discover used items and cars in a simple, clean interface.

## Screenshots

| Home | New Listing |
|------|-------------|
| ![Home](assets/images/Screenshot_1771528358.png) | ![New Listing](assets/images/Screenshot_1771529076.png) |

## Features

- **Home** – Browse fresh listings in a two-column grid
- **Categories** – Cars, Tech, Furniture, Home, Fashion, Electronics, Sports, Books, Toys, Garden, Tools, Appliances, Music, Baby, Other
- **Favorites** – Tap the heart on any listing to add/remove from favorites (with toast feedback)
- **Sell** – New Listing screen: add photos, title, price (€), category, condition, description, and location
- **Currency** – Euro (€) throughout the app

## Design

- **Colors** – Pure white (`#FFFFFF`) and pure black (`#000000`), with light gray accents
- **Font** – [Inter](https://fonts.google.com/specimen/Inter) (Google Fonts)
- **Style** – Minimal, mobile-first UI

## Tech Stack

- [Flutter](https://flutter.dev/) (Dart)
- [google_fonts](https://pub.dev/packages/google_fonts) for Inter

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.10.7+)

### Run the app

```bash
flutter pub get
flutter run
```

### Build

```bash
# Android
flutter build apk

# iOS
flutter build ios

# Web
flutter build web
```

## Görseller (Images)

Uygulama görsellerini şu klasöre koyun:

```
treggo/
└── assets/
    └── images/     ← Buraya .jpg, .png, .webp vb. ekleyin
```

Kodda kullanım:

```dart
Image.asset('assets/images/urun_foto.jpg')
// veya
DecorationImage(
  image: AssetImage('assets/images/placeholder.png'),
  fit: BoxFit.cover,
)
```

Yeni dosya ekledikten sonra `flutter pub get` çalıştırmanız yeterli (pubspec'te `assets/images/` zaten tanımlı).

## Project Structure

```
lib/
├── main.dart                 # App entry, theme
├── theme/
│   └── app_theme.dart        # Colors, Inter, Treggo theme
├── screens/
│   ├── home_screen.dart      # Home with search, categories, grid
│   └── new_listing_screen.dart  # Sell / New Listing form
└── widgets/
    ├── top_nav_bar.dart
    ├── marketplace_search_bar.dart
    ├── categories_row.dart
    ├── product_card.dart
    ├── fresh_finds_section.dart
    └── bottom_nav_bar.dart
```

## License

Private project. All rights reserved.
