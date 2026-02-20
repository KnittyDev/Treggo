# Treggo

Second-hand marketplace app for **Kosovo and the Balkan region**. List and discover used items and cars in a simple, clean interface.

## Screenshots

| Home | New Listing |
|------|-------------|
| ![Home](assets/images/Screenshot_1771528358.png) | ![New Listing](assets/images/Screenshot_1771529076.png) |

| Saved (My Saved) | Profile |
|------------------|---------|
| ![Saved](assets/images/mysaved.png) | ![Profile](assets/images/profilepage.png) |

| Messages | Chat |
|----------|------|
| ![Messages](assets/images/profilesmessages.png) | ![Chat](assets/images/messaging.png) |

## Features

### Navigation & Auth
- **Bottom nav** – Home, Saved, Sell (+), Inbox (Messages), Profile
- **Login / Register** – Email, password; app starts at login; sign up creates account and enters home
- **Currency** – Euro (€) throughout the app

### Home
- **Search** – “Search items, cars...” bar
- **Categories** – Cars, Tech, Furniture, Home, Fashion, Electronics, Sports, Books, Toys, Garden, Tools, Appliances, Music, Baby, Other (horizontal scroll)
- **Fresh finds** – Two-column grid of listings (image, price, time ago, title, location); heart to add/remove favorites with toast
- **Listing detail** – Tap a card → carousel, price, title, location, item details grid, description, Call / Message Seller; favorite in header

### Saved
- **Tabs** – Items (12), Searches (3)
- **Items** – Grid of saved listings (same card style); tap → listing detail; heart toggles favorite + toast
- **Searches** – List of saved search chips
- **Profile link** – “Saved” menu item opens Saved tab (navbar stays)

### Profile
- **Avatar** – Tap pencil icon to pick profile photo from gallery
- **Stats** – LISTINGS / SOLD / SAVED
- **My Listings** – Active / Sold tabs, list of user’s listings; tap → detail; more menu (Edit / Delete). Opens inside profile (navbar stays)
- **Saved** – Switches to Saved tab (navbar stays)
- **Payments** – Payment history (Sale / Purchase, amounts, dates). Opens inside profile (navbar stays)
- **Log out** – LOG OUT button; Version 2.4.0

### Messages
- **List** – Search, chat rows (avatar, name, preview, time, listing thumbnail); green dot when contact is online
- **Chat** – Header: back, avatar, name, ONLINE, listing thumbnail; TODAY separator; message bubbles (incoming gray, outgoing black); “Type a message…”, + and SEND; demo thread for Alex M. (vintage camera)

### Sell
- **New Listing** – Photos (gallery, up to 10), Title, Price (€), Category (with icons), Condition, Description, Location (default Pristina, Kosovo), Post Listing

## Design

- **Colors** – Pure white (`#FFFFFF`), pure black (`#000000`), light gray (`#F5F5F5`), gray text (`#9E9E9E`); favorite red `#ff385c`, active green `#22C55E` (messages)
- **Font** – [Inter](https://fonts.google.com/specimen/Inter) (Google Fonts)
- **Style** – Minimal, mobile-first UI

## Tech Stack

- [Flutter](https://flutter.dev/) (Dart)
- [google_fonts](https://pub.dev/packages/google_fonts) for Inter
- [image_picker](https://pub.dev/packages/image_picker) for photos (new listing, profile avatar)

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

Örnek dosyalar: `Screenshot_1771528358.png`, `Screenshot_1771529076.png`, `messaging.png`, `mysaved.png`, `profilepage.png`, `profilesmessages.png`.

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
├── main.dart                    # App entry, theme; starts at LoginScreen
├── theme/
│   └── app_theme.dart           # Colors, Inter, Treggo theme
├── models/
│   └── listing_detail.dart      # Listing detail model
├── screens/
│   ├── home_screen.dart         # Home / Saved / Messages / Profile body, bottom nav
│   ├── new_listing_screen.dart  # Sell – New Listing form
│   ├── listing_detail_screen.dart  # Listing carousel, details, Call / Message
│   ├── saved_screen.dart        # Saved – Items / Searches tabs, grid
│   ├── profile_screen.dart     # Profile – avatar, stats, My Listings / Saved / Payments
│   ├── my_listings_screen.dart  # My Listings – Active / Sold, list
│   ├── payments_screen.dart    # Payments – payment history (Sale / Purchase)
│   ├── messages_screen.dart    # Messages – chat list
│   ├── chat_screen.dart         # Chat – header, bubbles, input
│   ├── login_screen.dart        # Login
│   └── register_screen.dart    # Register
├── widgets/
│   ├── top_nav_bar.dart
│   ├── marketplace_search_bar.dart
│   ├── categories_row.dart
│   ├── product_card.dart
│   ├── fresh_finds_section.dart
│   ├── bottom_nav_bar.dart
│   └── (shared UI pieces)
└── utils/
    └── favorite_toast.dart      # Favorite add/remove toast
```

## License

Private project. All rights reserved.
