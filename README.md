# 🛒 Flutter Marketplace App

A high-fidelity mobile marketplace application built with **Flutter** and **GetX**. This project implements a pixel-perfect UI based on Figma designs, including a custom authentication flow and a modular marketplace interface.

---

## 🔗 Repository Link
[https://github.com/NazmulBhuiyanBD/Dotech.git](https://github.com/NazmulBhuiyanBD/Dotech.git)

---

## 🚀 Setup & Run Instructions

### Prerequisites
*   Flutter SDK installed (Stable channel)
*   Android Studio / VS Code with Flutter extensions
*   Active Emulator or Physical Device

### Installation
1.  **Clone the repository:**
    ```bash
    git clone https://github.com/NazmulBhuiyanBD/Dotech.git
    cd marketplace_app
    ```

2.  **Install Dependencies:**
    ```bash
    flutter pub get
    ```

3.  **Setup Assets:**
    Ensure your `assets/images/` folder contains the required images (topbg, GasolineBottle, cars, bikes, cng, truckBus, banners, etc.) as referenced in the code.

4.  **Run the App:**
    ```bash
    flutter run
    ```

---

## 🔐 Test Credentials

| Username | Password | Access Level |
| :--- | :--- | :--- |
| `shl0145` | `1` | Default Test Account |
| *(Any)* | *(Any)* | Create a new user via Sign-Up screen |

---

## 🛠 Important Decisions & Architecture

### 1. State Management: GetX
*   **Why?** Chosen for its high performance and minimal boilerplate. It handles **Dependency Injection** (AuthController), **Reactive State** (Username updates), and **Route Management** (Get.toNamed) in one unified package.

### 2. Authentication Flow
*   **Mock Database:** Implemented a local list-based database inside the `AuthController` to simulate real-world registration and login without requiring a backend.
*   **Navigation Security:** Used `Get.offAllNamed()` for login and logout. This clears the navigation stack, preventing users from using the "back" button to access protected screens after logging out.

### 3. Modular UI Components
*   **Widget Folder:** Created a dedicated `lib/widgets/` folder. Reusable elements like the `CategoryItem` (with the gradient border) and `ProductCard` were separated to keep the `MarketplaceScreen` code readable and maintainable.
*   **Layout Spacing:** Implemented specific white-space ratios (SizedBox heights) to ensure the UI feels "breathable" and matches the professional Figma aesthetics.

### 4. Custom Bottom Navigation
*   **Floating Center Button:** Used a nested Container approach within a `FloatingActionButton` to create the gradient effect with a thick white border ring.
*   **Notched Design:** Utilized `CircularNotchedRectangle` to create the smooth cutout in the BottomAppBar.

---

## 📦 Build Instructions

### **Android (APK)**
To generate a release APK for testing:
```bash
flutter build apk --release