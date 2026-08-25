# 🚗 Car Rentals App (iOS)

A premium, modern Car Rental mobile application built with **Flutter**, designed specifically for **iOS**. It provides a seamless experience for searching, booking, and managing car rentals worldwide (powered by CarTrawler).

---

## 📱 Platform Target
> **Note:** This codebase is configured and tailored specifically as an **iOS Application**.

---

## ✨ Features

- 🚘 **Worldwide Car Rental Search**: Fast and intuitive webview integration for booking cars globally.
- 📋 **Manage Bookings**: Easily access, modify, or view existing car rental reservations.
- 🎨 **Modern & Clean UI**: Custom themes, sleek animations (Lottie & Flutter Animate), and modern Google Fonts typography.
- 🔄 **State Management**: Built using `Provider` for clean architecture and state handling.
- 📍 **Declarative Navigation**: Implemented with `go_router` for deep linking and navigation flow.
- 💾 **Persistent Settings**: Local storage integration via `shared_preferences` for onboarding & user preferences.

---

## 🛠️ Tech Stack & Dependencies

- **Framework:** Flutter (iOS target)
- **State Management:** `provider`
- **Routing:** `go_router`
- **WebView:** `webview_flutter` & `webview_flutter_wkwebview`
- **UI Components:** `google_fonts`, `flutter_animate`, `lottie`
- **Utilities:** `url_launcher`, `share_plus`, `shared_preferences`

---

## 🎨 Setting Up App Icon (iOS)

To update or set the App Icon for iOS:

### Option 1: Via Xcode (Recommended)
1. Open the iOS project in Xcode:
   ```bash
   open ios/Runner.xcworkspace
   ```
2. In Xcode's left sidebar, navigate to **Runner** > **Assets** (or `Assets.xcassets`).
3. Select **AppIcon**.
4. Drag and drop your square icon images (1024x1024 px for App Store) into the corresponding resolution slots.

### Option 2: Via `flutter_launcher_icons` Package
1. Add your icon PNG file to `assets/icon/icon.png` (1024x1024 px).
2. Add `flutter_launcher_icons` to `pubspec.yaml` dev dependencies:
   ```yaml
   dev_dependencies:
     flutter_launcher_icons: ^0.13.1

   flutter_launcher_icons:
     ios: true
     image_path: "assets/icon/icon.png"
   ```
3. Run the generator command:
   ```bash
   dart run flutter_launcher_icons
   ```

---

## 🚀 How to Run (iOS)

1. **Clone the repository:**
   ```bash
   git clone https://github.com/itxwaleed/Car-Rental.git
   cd Car-Rental
   ```

2. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```

3. **Install CocoaPods for iOS:**
   ```bash
   cd ios
   pod install
   cd ..
   ```

4. **Run on iOS Simulator or Device:**
   ```bash
   flutter run
   ```

---

## 📤 Git Commands to Push to GitHub

Execute the following commands in your terminal to push this full project to your GitHub repository:

```bash
# 1. Initialize Git repository (if not already initialized)
git init

# 2. Add all project files
git add .

# 3. Commit the changes
git commit -m "Initial commit - Car Rentals iOS App full codebase"

# 4. Set default branch to main
git branch -M main

# 5. Connect to your GitHub repository
git remote add origin https://github.com/itxwaleed/Car-Rental.git

# 6. Push to GitHub
git push -u origin main
```

> **Note:** If the remote origin is already set, you can update it using:
> ```bash
> git remote set-url origin https://github.com/itxwaleed/Car-Rental.git
> git push -u origin main
> ```

---

## 📜 License
Private & Proprietary - All rights reserved.
