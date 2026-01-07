# 🌍 Temtum Tswana App

A cross-platform Flutter application that helps users **discover restaurants, shops, hotels and local experiences**, place customized orders, manage a **multi-store basket**, and pay using a built-in **wallet**.

---

## Android release AAB

storePassword=tswana123
keyPassword=tswana123
keyAlias=tswana
storeFile=upload-keystore.jks
---

## Table of Contents
- [Project Structure](#project-structure)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Screenshots](#screenshots)
- [Getting Started](#getting-started)
- [Configuration](#configuration)
- [Permissions](#permissions)
- [Project Conventions](#project-conventions)
- [Testing](#testing)
- [Roadmap](#roadmap)
- [Contributing](#contributing)
- [License](#license)
- [How to add images to this README](#how-to-add-images-to-this-readme)

---

## Project Structure

```
lib/
 ├─ common/         # Common/global providers used across the app
 ├─ extensions/     # (unused for now; can be ignored)
 ├─ models/         # Freezed data models + JSON (immutable, copyWith, etc.)
 ├─ screens/        # Features, each with its own modules:
 │   ├─ views/      # Pure screen widgets & routing entrypoints
 │   ├─ widgets/    # Feature-scoped widgets
 │   ├─ sheets/     # Bottom sheets / modal UIs
 │   └─ providers/  # State management (Provider) for that feature
 ├─ services/       # API/services, networking, SDK wrappers
 ├─ utils/          # Helpers & utility functions
 ├─ widgets/        # Reusable/common widgets shared across features
 └─ main.dart       # Application entrypoint
```

> **Note:** `common` is for app-wide providers. `extensions` is currently unused.

![Folder structure](./screenshots/structure.png)

---

## Features

### 🔐 Authentication & Onboarding
- Login / Register
- **KYC verification** with document uploads (camera & file picker)

### 🗺️ Explore Nearby
- Restaurants, shops, hotels & **experiences** list
- **Google Maps** view to see places on the map
- Distance & basic details at a glance

### 🛒 Multi-Store Basket
- Separate baskets for **restaurants** and **shops**
- Configurable items (options, addons, notes)
- **Booking/configure** flow (e.g., people count, time, etc.)

### 👛 Wallet
- Deposit/Top-up TSW credits
- Transaction history

### 👤 Profile
- Personal info & cards
- **Order & reservation history**
- Security, Legal, Help & Support

### ✨ UX
- Smooth loading states (Shimmer), Lottie animations
- Guided feature tours (ShowcaseView)
- Camera & QR/Barcode scanning (Mobile Scanner)

---

## Tech Stack

- **Flutter**
- **State Management:** `provider`
- **Networking:** `http`
- **Modeling:** `freezed_annotation`, `json_annotation`
- **Payments:** `flutter_stripe`
- **Media & Files:** `camera`, `file_picker`
- **Scanning:** `mobile_scanner`
- **Maps & Location:** `google_maps_flutter`, `geolocator`
- **UI/Animations:** `shimmer_animation`, `lottie`, `showcaseview`

---

## Screenshots

| Home | Explore | Wallet | Profile | Basket |
|:---:|:---:|:---:|:---:|:---:|
| ![](./screenshots/home.jpeg) | ![](./screenshots/explore.jpeg) | ![](./screenshots/wallet.jpeg) | ![](./screenshots/profile.jpeg) | ![](./screenshots/basket.jpeg) |

---

## Getting Started

### Prerequisites
- Flutter SDK `>= 3.0`
- Android Studio / Xcode
- Stripe account (for payments)
- Google Maps API keys (Android & iOS)

### Setup

```bash
# Clone
git clone https://github.com/your-username/tswana-app.git
cd tswana-app

# Dependencies
flutter pub get

# Run
flutter run
```

---

## Configuration

Create a `.env` (or use `--dart-define`) for secrets:

```bash
API_BASE_URL=https://api.yourdomain.com
STRIPE_PUBLISHABLE_KEY=pk_test_xxx
GOOGLE_MAPS_API_KEY=AIzaSy...
```

**Android**
- Add Maps key to `android/app/src/main/AndroidManifest.xml` under `<application>`.
- Configure Stripe per `flutter_stripe` docs.

**iOS**
- Add Maps key to `AppDelegate.swift` (`GMSServices.provideAPIKey(...)`).
- Set `NSCameraUsageDescription`, `NSLocationWhenInUseUsageDescription`, etc., in `Info.plist`.

---

## Permissions

**Android (AndroidManifest.xml)**
```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
```

**iOS (Info.plist)**
```xml
<key>NSCameraUsageDescription</key><string>Needed to capture documents.</string>
<key>NSPhotoLibraryUsageDescription</key><string>Needed to pick document photos.</string>
<key>NSLocationWhenInUseUsageDescription</key><string>Needed to show places near you.</string>
```

---

## Project Conventions

- **Provider-first:** global providers in `lib/common`, feature providers under `lib/screens/**/providers`.
- **Freezed models** in `lib/models` with generated code.
- **Services** are stateless wrappers around HTTP/SDKs; no UI logic.
- **Widgets** in `lib/widgets` are shareable & theme-friendly.

**Generate code**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## Testing

```bash
flutter test              # unit/widget tests
# flutter drive ...       # integration tests (optional)
```

---

## Roadmap

- Push notifications
- Rewards & Loyalty
- Multi-language (i18n)
- Dark mode

---

## Contributing

1. Fork the repo  
2. Create a feature branch: `git checkout -b feat/my-feature`  
3. Commit: `git commit -m "feat: add my feature"`  
4. Push: `git push origin feat/my-feature`  
5. Open a PR  

---

## License

MIT © Tswana Team

---

## How to add images to this README

1. Create a folder in your repo root:
   ```bash
   mkdir -p screenshots
   ```
2. Copy your images into that folder (JPG/PNG). Suggested names:
   - `screenshots/home.jpeg`
   - `screenshots/explore.jpeg`
   - `screenshots/wallet.jpeg`
   - `screenshots/profile.jpeg`
   - `screenshots/basket.jpeg`
   - `screenshots/structure.png` (folder structure)
3. Reference images in Markdown using **relative paths**:
   ```markdown
   ![](./screenshots/home.jpeg)
   ```
4. For screenshot grids:
   ```markdown
   | Home | Explore |
   |:---:|:---:|
   | ![](./screenshots/home.jpeg) | ![](./screenshots/explore.jpeg) |
   ```
5. To control width, you can use HTML inside Markdown:
   ```html
   <img src="./screenshots/home.jpeg" alt="Home" width="300"/>
   ```
6. Commit:
   ```bash
   git add README.md screenshots/*
   git commit -m "docs: add screenshots"
   git push
   ```
