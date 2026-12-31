# Purchase Breakup

A responsive Flutter UI implementing a **Purchase breakup by year** card with a custom-painted 3D isometric stacked bar chart.

## Screenshot

![Purchase breakup by year](screenshots/home.png)

## Demo & Downloads

- **Android APK**: [Download APK](https://drive.google.com/file/d/1Xx8KHA2kx4AepSSOTHtkPqM0gMfUWq7f/view?usp=drive_link)
- **Screen Recording**: [Watch Demo Video](https://drive.google.com/file/d/1CBB4D9HCKMi1vMHQS2hPNWIvLvWdyCwm/view?usp=sharing)
- **App Screenshot**: [View Screenshot](https://drive.google.com/file/d/1hLHs22yQJZFgec3VZnQpOsy7jKywCDan/view?usp=sharing)

## Features

- **Custom 3D Isometric Chart**: Stacked 3D prisms with distinct top, left, and right face shading, dashed horizontal gridlines, and a soft oval base platform rendered via `CustomPaint`.
- **Responsive Design**: Adapts padding, card width, typography, and chart dimensions across mobile and tablet viewports (`LayoutBuilder` + `TextScaler` support).
- **Release-Ready**: Isolated chart rendering with `RepaintBoundary`, value-equality checks in `shouldRepaint`, and `Semantics` labels for screen readers.
- **Modular Architecture**: Feature-first structure with every Dart file kept under 150 lines.

## Project Structure

```text
lib/
├── main.dart
└── features/
    └── purchase_breakup/
        ├── models/
        │   └── year_breakup_data.dart
        ├── painters/
        │   ├── chart_canvas_helpers.dart
        │   └── isometric_bar_chart_painter.dart
        ├── screens/
        │   └── home_page.dart
        └── widgets/
            └── purchase_breakup_card.dart
test/
└── widget_test.dart
```

## Getting Started

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run
```

## Quality Checks & Release Build

```bash
# Static analysis
flutter analyze

# Run widget tests (mobile & tablet viewports)
flutter test

# Build release bundle (Web)
flutter build web --release
```

## Customization

Pass custom `title`, `yLabels`, or `data` to `PurchaseBreakupCard`, or update the default values and segment palettes in `lib/features/purchase_breakup/models/year_breakup_data.dart`.
