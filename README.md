# BEMRIX Wallet 📱💸

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Riverpod](https://img.shields.io/badge/Riverpod-State%20Management-blueviolet?style=for-the-badge)

A premium, high-fidelity Fintech Wallet Dashboard application built with Flutter. Designed for a software agency portfolio, this app features state-of-the-art UI/UX, complex micro-interactions, glassmorphism, and a meticulously crafted dark/light mode experience.

## ✨ Key Features & Highlights

*   **Biometric Lock Screen**: An immersive initial route featuring a press-and-hold fingerprint animation, radial gradients, and a seamless success state transition.
*   **Animated Onboarding Flow**: A custom 3-page introduction with floating gradient orbs, pulsing icons, and highly polished page transitions.
*   **Interactive 3D Parallax Card**: A highly interactive credit card on the home screen that tilts as you drag, complete with a realistic running shimmer effect. Tap to trigger a 3D flip revealing the CVV and magnetic strip.
*   **Dynamic Theme Toggle (Riverpod)**: A beautifully architected Light & Dark theme system. Users can toggle appearances instantly, powered by Riverpod state management.
*   **Interactive Send Money Flow**: A dedicated slide-in flow featuring a custom animated keypad that restricts decimals, shakes on invalid input, and rewards the user with a stunning success dialog.
*   **Slide-in Notification Center**: Categorized alerts (Payments, Security, Promos) accessible directly from the home screen bell icon with custom unread states.
*   **Real-Time Currency Converter**: Embedded directly in the dashboard, featuring animated number transitions (`TweenAnimationBuilder`) and input formatting.
*   **Analytics & Data Visualization**: Smooth, animated spline charts (`fl_chart`) with gradient area fills, touch tooltips, and category breakdowns.

## 🛠 Tech Stack & Architecture

*   **Framework**: Flutter & Dart
*   **State Management**: Riverpod (`flutter_riverpod`)
*   **Routing**: GoRouter (`go_router`) with nested `ShellRoute` navigation
*   **Design System**: Custom centralized `AppTheme` with scalable typography (`google_fonts`)
*   **Icons**: Iconsax (`iconsax`)

The app follows a strict **Feature-First Architecture** for maximum scalability and maintainability:
```text
lib/
├── core/
│   ├── models/       # Data models
│   ├── providers/    # Global Riverpod state
│   ├── router/       # GoRouter configuration
│   └── theme/        # Centralized styling and design tokens
├── features/
│   ├── analytics/    # Charts and statistics 
│   ├── auth/         # Biometric lock screen
│   ├── dashboard/    # Main home screen, cards, quick actions
│   ├── notifications/# Alerts and messages
│   ├── onboarding/   # Intro flow
│   ├── profile/      # User settings & Theme toggle
│   ├── shell/        # Bottom navigation wrapper
│   └── transactions/ # Send money, history
└── main.dart
```

## 🚀 Getting Started

1. **Clone the repository**
```bash
git clone https://github.com/bachauzair/bemrix-wallet-app.git
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
flutter run
```

## 📸 Animations to Look Out For
When reviewing the codebase or running the app, be sure to check out:
- Dragging your finger across the **Balance Card** on the home screen.
- Tapping the Balance Card to see the **3D Flip**.
- Pressing and holding the **Fingerprint Icon** on the initial lock screen.
- Tapping the **Send** button and entering $0 to see the **error shake animation**.

---
*Designed & Developed for the BEMRIX Software Agency Portfolio.*
