# Flutter UI Kit 🎨

A production-quality Flutter component showcase demonstrating advanced animations, custom painters, and interactive UI patterns.

Built with **Flutter 3.x · Dart 3 · Google Fonts**

---

## Screens

| Screen | What it demos |
|---|---|
| **Animated Buttons** | Scale on press, morphing loading state, animated like button, slider |
| **Custom Painter** | Wave animation, circular arc progress, rotating geometric art |
| **Page Transitions** | Slide-up, fade, scale, and Hero animation |
| **Cards & Microinteractions** | Flip card, expandable card, swipe-to-dismiss list |
| **Loaders & Skeletons** | Shimmer skeleton, pulse loader, bouncing dots, spinners, progress bar |

---

## Getting started

```bash
git clone https://github.com/your-username/flutter_ui_kit.git
cd flutter_ui_kit
flutter pub get
flutter run
```

Runs on Android, iOS, and web.

---

## Key techniques

- `AnimationController` + `CurvedAnimation` for fine-grained control
- `AnimatedContainer` / `AnimatedSwitcher` for implicit animations
- `CustomPainter` for wave, arc progress, and geometric canvas drawing
- `PageRouteBuilder` for custom page transitions
- `Hero` widget for shared-element transitions
- `Dismissible` for swipe-to-dismiss
- `ShaderMask` + `LinearGradient` for shimmer effect
- `TweenAnimationBuilder` for self-contained entrance animations

---

## Project structure

```
lib/
├── main.dart
├── theme/
│   └── app_theme.dart       # Colors, typography, ThemeData
├── models/
│   └── component_item.dart  # Data model for home list
└── screens/
    ├── home_screen.dart              # Staggered list entrance
    ├── animated_buttons_screen.dart  # Button demos
    ├── custom_painter_screen.dart    # Canvas painting
    ├── page_transitions_screen.dart  # Navigation transitions
    ├── cards_screen.dart             # Card interactions
    └── loaders_screen.dart           # Loading states
```

---

## Author

**Marwa Abdul Azees** — Flutter Developer  
[LinkedIn](https://linkedin.com/in/marwa-abdul-azees) · [GitHub](https://github.com/your-username)
