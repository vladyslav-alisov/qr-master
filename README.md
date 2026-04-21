<div align="center">
  <img src="assets/images/logo.png" width="160" height="160" alt="QR Master Logo">
  <h1>QR Master</h1>
  <p><strong>The ultimate QR Code suite for scanning, creating, and managing all your digital links.</strong></p>

  [![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev)
  [![Riverpod](https://img.shields.io/badge/Riverpod-%23212121.svg?style=for-the-badge&logo=riverpod&logoColor=white)](https://riverpod.dev)
  [![ObjectBox](https://img.shields.io/badge/ObjectBox-%23000000.svg?style=for-the-badge&logo=sqlite&logoColor=white)](https://objectbox.io)
  [![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

</div>

---

## ✨ Features

- 🔍 **Ultra-Fast Scanning**: Instant recognition of QR codes and barcodes using the latest camera technology.
- 🎨 **Custom QR Creation**: Generate personalized QR codes for URLs, WiFi, Contacts, Text, and more.
- 🗂️ **Organized History**: All your scanned and created codes are saved locally using ObjectBox for blazing-fast access.
- 💎 **Premium Experience**: Integrated with Apphud for seamless subscription management and exclusive features.
- 🌍 **Global Support**: Built-in internationalization to support multiple languages.
- 📱 **Modern UI/UX**: A sleek, premium design with smooth transitions and a native feel.

## 🛠️ Tech Stack

- **Core**: [Flutter](https://flutter.dev) & [Dart](https://dart.dev)
- **State Management**: [Riverpod](https://riverpod.dev) for robust, testable, and reactive state.
- **Navigation**: [GoRouter](https://pub.dev/packages/go_router) for declarative routing.
- **Persistence**: [ObjectBox](https://objectbox.io) for high-performance offline storage.
- **Scanning**: [Mobile Scanner](https://pub.dev/packages/mobile_scanner) for reliable camera interaction.
- **Monetization**: [Apphud](https://apphud.com) for in-app purchases and subscriptions.
- **Fonts**: [Google Fonts (Inter)](https://fonts.google.com/specimen/Inter) for premium typography.

## 🏗️ Architecture

QR Master follows a **Feature-first Clean Architecture** pattern, ensuring scalability, maintainability, and clear separation of concerns.

```tree
lib/
├── app/          # Theme, Router, and global configurations
├── bootstrap/    # App initialization logic
├── core/         # Shared services, models, and utilities
└── features/     # Feature-based modules (Scan, Create, History, Paywall)
    ├── scan/     # Scanning logic and UI
    ├── create_qr/# Generation of custom QR codes
    └── history/  # Persistence and history management
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (v3.11.4 or higher)
- Android Studio / VS Code with Flutter extensions
- CocoaPods (for iOS development)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/qr_master.git
   cd qr_master
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code (for ObjectBox)**
   ```bash
   dart run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.



