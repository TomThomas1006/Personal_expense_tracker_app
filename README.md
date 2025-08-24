# Expense Tracker App

A minimalistic and intuitive Expense Tracker application built with Flutter, Firebase for backend services, and the BLoC pattern for state management. This app helps users monitor their income and expenses, providing a clear overview of their financial health through interactive charts and summaries.

## ✨ Features

Here's what you can do with the Expense Tracker:

*   **User Authentication:** Secure sign-up, login, and logout functionalities using Firebase Authentication.
*   **Theme Switching:** Seamlessly switch between beautiful light and dark modes.
*   **Add & Edit Transactions:** Easily add new income or expense transactions with details like amount, category, description, and date. Existing transactions can also be edited.
*   **Delete Transactions:** Remove unwanted transactions.
*   **Home Dashboard:**
    *   View your total account balance, total income, and total expenses at a glance.
    *   Interactive line chart visualizing income and expense trends.
    *   Filter chart data by daily, weekly, or monthly periods.
*   **Summary Screen:**
    *   Get an overall financial summary with total income, total expenses, and net balance.
    *   A pie chart showing expenses broken down by category, with interactive legends.
    *   Filter summary data by daily, weekly, or monthly periods.
*   **User Profile:** A simple profile view showing the logged-in user's email and a logout option.
*   **Onboarding Experience:** A smooth onboarding flow for new users.
*   **Minimalistic UI/UX:** A clean, modern, and smooth user interface with pleasant transitions, appropriate icons, rounded corners, and subtle shadows for buttons and cards.

## 🚀 Setup and Installation

Follow these steps to get the Expense Tracker up and running on your local machine.

### Prerequisites

*   **Flutter SDK:** [Install Flutter](https://flutter.dev/docs/get-started/install)
*   **Android SDK (for Android development):** Install via [Android Studio](https://developer.android.com/studio)
    *   Ensure `ANDROID_HOME` environment variable is set to your Android SDK path.
*   **Xcode (for iOS development):** Install from the Mac App Store.
*   **Firebase Project:** A Firebase project configured for your application.

### 💻 Cloning the Repository

```bash
git clone https://github.com/your-username/expense_tracker.git
cd expense_tracker
```

### 📦 Installing Dependencies

Install the necessary Flutter packages:

```bash
flutter pub get
```

### ⚙️ Firebase Configuration

The app uses Firebase for authentication and data storage (Firestore). You need to link your Firebase project to this Flutter application.

1.  **Create a Firebase Project:**
    *   Go to the [Firebase Console](https://console.firebase.google.com/).
    *   Create a new project or select an existing one.

2.  **Add Android App to Firebase:**
    *   In your Firebase project, add an Android application.
    *   Follow the setup wizard:
        *   **Android package name:** `com.example.expense_tracker` (found in `android/app/src/main/AndroidManifest.xml`)
        *   **Debug signing certificate SHA-1:** You can generate this by running `keytool -list -v -keystore "%USERPROFILE%\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android` in your terminal.
    *   Download the `google-services.json` file and place it in the `android/app/` directory.

3.  **Add iOS App to Firebase:**
    *   In your Firebase project, add an iOS application.
    *   Follow the setup wizard:
        *   **iOS bundle ID:** `com.example.expenseTracker` (found in `ios/Runner.xcodeproj/project.pbxproj` or in Xcode under `Runner > General > Bundle Identifier`)
    *   Download the `GoogleService-Info.plist` file and place it in the `ios/Runner/` directory.

4.  **FlutterFire Configuration:**
    *   Run the FlutterFire CLI command to generate `lib/firebase_options.dart`:

    ```bash
    flutterfire configure
    ```

5.  **Firebase Firestore Security Rules:**
    Set the following security rules in your Firebase Firestore console to ensure users can only access their own data:

    ```firestore
    rules_version = '2';
    service cloud.firestore {
      match /databases/{database}/documents {
        match /users/{userId} {
          allow read, write: if request.auth != null && request.auth.uid == userId;

          match /transactions/{document=**} {
            allow read, write: if request.auth != null && request.auth.uid == userId;
          }
        }
      }
    }
    ```

6.  **Firebase Firestore Indexes:**
    The application uses queries that require a composite index for optimal performance. You will need to create this index manually in the Firebase console.

    *   Go to **Firestore Database** -> **Indexes** in your Firebase project.
    *   Click "Add Exemption" or "Create Index".
    *   **Collection ID:** `transactions`
    *   **Fields indexed:**
        *   `type` (Ascending)
        *   `date` (Descending)
    *   **Query scope:** Collection
    *   Ensure the index is **Enabled**.

### ▶️ How to Run the App

After completing the setup, you can run the application:

1.  **Start a Device/Emulator:**
    *   For Android: Open Android Studio and start an AVD (Android Virtual Device) or connect a physical Android device.
    *   For iOS: Open Xcode and start a simulator or connect a physical iOS device.

2.  **Run the App:**

    ```bash
    flutter run
    ```

### 📦 Building an APK (Android)

To build a release-mode APK for distribution:

```bash
flutter build apk --release
```

The generated APK file will be located at `build/app/outputs/flutter-apk/app-release.apk`.
Remember to have your `ANDROID_HOME` environment variable properly configured.

---

This `README.md` should provide a comprehensive guide for anyone looking to understand, set up, and run your Expense Tracker application.
