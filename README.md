# Episcope App

Episcope is a cinematic epidemic surveillance and visualization platform designed for health officials to track pathogen transmission networks and jurisdictional risk factors in real-time.

## Project Structure

```text
episcope_app/
├── lib/
│   ├── main.dart             # Main application entry point
│   ├── core/
│   │   ├── constants/        # Color, String, and API constants
│   │   ├── theme/            # AppTheme and dynamic TextStyles
│   │   └── utils/            # Validators, calculators, and helpers
│   ├── models/               # Data structures for user, country, disease, and network-nodes
│   ├── services/             # API, Auth, and Disease logic services
│   ├── providers/            # State management with Provider pattern
│   ├── routes/               # App navigation and route generation
│   ├── screens/              # UI screens (Splash, Auth, Home, Detail, Network, Profile)
│   ├── widgets/              # Reusable components (Cards, Indicators, Buttons)
│   └── config/               # Environment configuration
├── assets/                   # Static assets (images, icons, animations)
├── pubspec.yaml              # Dependencies and configuration
└── README.md                 # Project documentation
```

## Features

- **Global Health Dashboard**: Real-time tracking of active pathogens.
- **Cinematic Visuals**: Dark-themed, high-contrast dashboard for mission-critical focus.
- **Transmission Network Map**: Visualization of infection nodes and vectors.
- **Jurisdictional Risk Monitoring**: High-detail country-level surveillance.

## Getting Started

1. Ensure you have the Flutter SDK installed.
2. Run `flutter pub get` to install dependencies.
3. Use `flutter run` to launch on your preferred device.
