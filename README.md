# 📱 Flutter E-Commerce & Product Management App

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev/)
[![Firebase](https://img.shields.io/badge/Firebase-%23FFA611.svg?style=for-the-badge&logo=firebase&logoColor=black)](https://firebase.google.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

A feature-rich Flutter mobile application featuring authentication, real-time Cloud Firestore integration, Firebase Storage image uploads, dynamic product listings, and an interactive dashboard.

---

## 🌟 Key Features

### 🔐 Authentication & Account Management
- **User Registration**: Secure sign-up with validations for full name, email, contact number, password, and gender selection.
- **User Login**: Session authentication with local persistence via `SharedPreferences`.
- **Password Recovery Flow**: Forgot password workflow allowing password recovery and reset.
- **User Profile**: Dedicated profile view and sign-out functionality.

### 🛍️ Product Catalog & Dashboard
- **Interactive Carousel**: Promotional banner slider powered by `carousel_slider` with `dots_indicator`.
- **Real-Time Product Feed**: Fetches real-time catalog items from Cloud Firestore.
- **Detailed Product Cards**: Displays product images, names, descriptions, prices, and user ratings.
- **Navigation Drawer**: Quick access to Home, Add Product, Favorites, and Sign Out.

### 📸 Product Creation & Media Upload
- **Image Picker**: Select product photos using Camera or Gallery via `image_picker`.
- **Cloud Storage**: Seamlessly upload images directly to Firebase Storage and retrieve public URLs.
- **Firestore Integration**: Add product records (name, price, description, rating, image URL) into the `Products` collection.

---

## 🛠️ Tech Stack & Dependencies

| Category | Package / Tool | Purpose |
| :--- | :--- | :--- |
| **Framework** | [Flutter](https://flutter.dev/) | Cross-platform UI toolkit |
| **Language** | [Dart](https://dart.dev/) | Client-optimized programming language |
| **Backend & Cloud** | [Firebase Core](https://pub.dev/packages/firebase_core) | Firebase initialization |
| **Database** | [Cloud Firestore](https://pub.dev/packages/cloud_firestore) | NoSQL real-time document database |
| **Storage** | [Firebase Storage](https://pub.dev/packages/firebase_storage) | Cloud object storage for product images |
| **Local Storage** | [Shared Preferences](https://pub.dev/packages/shared_preferences) | Persistent user session storage |
| **Media Selection** | [Image Picker](https://pub.dev/packages/image_picker) | Camera and photo gallery access |
| **UI Components** | [Carousel Slider](https://pub.dev/packages/carousel_slider) & [Dots Indicator](https://pub.dev/packages/dots_indicator) | Banner slider with page indicators |
| **Notifications** | [Fluttertoast](https://pub.dev/packages/fluttertoast) | Toast alerts and user feedback |

---

## 📁 Project Structure

```text
new_project/
├── android/                   # Android native configuration and build files
├── assets/
│   └── images/                # Asset images (splash, login, placeholders, banners)
├── ios/                       # iOS native configuration and project files
├── lib/
│   ├── main.dart              # Application entry point and theme setup
│   ├── SplashScreen.dart      # Splash screen with auto-navigation
│   ├── login.dart             # Login screen with session persistence
│   ├── registration.dart      # User registration form with validation
│   ├── Forgetpassword.dart    # Forgot password screen
│   ├── recoverypass.dart      # Password recovery and reset screen
│   ├── dashboard.dart         # Main dashboard with banner slider & product feed
│   ├── AddProduct.dart        # Screen for uploading new products & images
│   ├── Profile.dart           # User profile screen
│   ├── ProductModel.dart      # Product data model
│   ├── common.dart            # Reusable UI widgets, dialogs, and toast helpers
│   └── firebase_options.dart  # Firebase platform configuration (FlutterFire CLI)
├── pubspec.yaml               # Package dependencies and asset declarations
└── README.md                  # Project documentation
```

---

## 🚀 Getting Started

### Prerequisites

Ensure you have the following installed on your system:
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (`>=3.3.4 <4.0.0`)
- [Dart SDK](https://dart.dev/get-dart)
- [Android Studio](https://developer.android.com/studio) or [VS Code](https://code.visualstudio.com/) with Flutter extension
- An active [Google Firebase](https://console.firebase.google.com/) project

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/dipharsh/new_project.git
   cd new_project
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase:**
   - Ensure you have the FlutterFire CLI installed:
     ```bash
     dart pub global activate flutterfire_cli
     ```
   - Configure the project with your Firebase account:
     ```bash
     flutterfire configure
     ```
   - Ensure `google-services.json` is placed in `android/app/` if configuring Android manually.

4. **Run the Application:**
   ```bash
   flutter run
   ```

---

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!
Feel free to check the [issues page](https://github.com/dipharsh/new_project/issues).

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.
