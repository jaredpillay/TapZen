# TapZen - Digital Fidget Toy Simulator

A comprehensive fidget game app built with Flutter using **Clean Architecture** principles. Help users take short breaks, reduce stress, and enjoy tactile satisfaction with haptics and sound effects.

🎮 **[Download APK](#installation)** | 📖 **[Documentation](#architecture)** | 🎨 **[Themes](#-themes)**

---

## 🎯 Game Modes

### 🎪 Fidget Spinner
- **Swipe gestures** to spin the spinner smoothly
- **Physics simulation** with friction for realistic spin decay
- **Glowing trails** that appear while spinning
- **Haptic feedback** on spin initiation
- **Spin counter** and statistics tracking
- **Customizable colors** based on selected theme

**How to Play:** Swipe across the spinner. The faster you swipe, the faster it spins!

### 🎁 Fidget Cube
- **6 interactive sides** with unique behaviors:
  - Tap sides: Quick haptic response
  - Toggle sides: Switch state with audio feedback
  - Slide side: Smooth interaction
- **Individual side counters** for each interaction
- **Satisfying haptic responses** (light, medium impacts)
- **Interactive animations** on button press
- **Total interaction tracking**

**How to Play:** Tap each colored side to interact. Toggle sides switch states with each tap!

### 💣 Bubble Pop
- **12 interactive bubbles** arranged in a 3x4 grid
- **Scale animations** when bubbles are popped
- **Sound effects** for each pop
- **Vibration feedback** with every bubble
- **Score calculation** (10 points per bubble)
- **Level completion** detection with celebration
- **Gradient colors** matching theme

**How to Play:** Tap the bubbles to pop them! Pop all 12 to complete the level.

### 📊 Stress Meter
- **Real-time stress tracking** (0-100 scale)
- **Visual stress categories:**
  - 0-25: Relaxed 😌
  - 25-50: Calm 🙂
  - 50-75: Stressed 😟
  - 75-100: Very Stressed 😰
- **Circular progress indicator** with animated values
- **Color-coded feedback** (green → red)
- **Contextual messages** based on stress level
- **Decreases while playing** each game mode

---

## 🎨 Themes

TapZen includes **3 beautiful theme options** with customizable colors and gradients:

### 🌸 Pastel Theme
Soft, calming colors perfect for relaxation
- Primary: Light Blue (#B8E6F5)
- Secondary: Soft Pink (#FFC7E1)
- Accent: Mint Green (#D5F4E6)

### 💫 Neon Theme
Vibrant, energetic colors for dynamic gameplay
- Primary: Neon Green (#00FF88)
- Secondary: Hot Pink (#FF006E)
- Accent: Cyan (#00D9FF)

### 🪵 Wood Theme
Natural, earthy colors for a calming experience
- Primary: Sienna (#A0522D)
- Secondary: Saddle Brown (#8B4513)
- Accent: Tan (#D2B48C)

---

## ⚙️ Features & Settings

### 🔧 Customization Options
- **Theme Selection**: Switch between Pastel, Neon, and Wood themes
- **Haptic Intensity**: Adjust vibration strength (0-100%)
- **Sound Effects**: Toggle sound on/off
- **Break Reminders**: Hourly notifications for fidget breaks

### 📱 Haptic Feedback
- **Light Impact**: Cube taps and toggles
- **Medium Impact**: Cube interactions and game events
- **Heavy Impact**: Bubble pops
- **Vibration**: Selection clicks and feedback
- **Customizable Intensity**: From 0% to 100%

### 🔊 Audio Feedback
- **Tap Sound**: For cube interactions (~200ms duration)
- **Pop Sound**: For bubble pops (~150ms duration)
- **Spin Sound**: For spinner activation (~100ms duration)
- **Toggle Sound**: For cube toggle switches (~100ms duration)
- **Toggle Muting**: Disable all sound effects in settings

### 🔔 Break Reminders
- **Hourly Notifications**: Encourages regular breaks
- **Customizable Schedule**: Enable/disable at any time
- **Local Notifications**: No internet required
- **Non-intrusive**: Happens in background

---

## 📊 Architecture

This project follows **Clean Architecture** with a clear separation of concerns across 4 layers:

### 1. **Domain Layer** (Business Logic)
```
domain/
├── entities/          # Core business models
│   ├── stress_state.dart
│   ├── spinner_state.dart
│   ├── bubble_pop_state.dart
│   └── cube_state.dart
├── repositories/      # Abstract interfaces
│   ├── stress_repository.dart
│   ├── spinner_repository.dart
│   ├── bubble_pop_repository.dart
│   └── cube_repository.dart
└── usecases/         # Business logic operations
    ├── stress_usecases.dart
    ├── spinner_usecases.dart
    ├── bubble_pop_usecases.dart
    └── cube_usecases.dart
```

### 2. **Data Layer** (Data Management)
```
data/
├── datasources/      # Local/remote data sources
│   └── game_local_data_source.dart
├── models/           # Data models with serialization
│   ├── stress_state_model.dart
│   ├── spinner_state_model.dart
│   ├── bubble_pop_state_model.dart
│   └── cube_state_model.dart
└── repositories/     # Repository implementations
    └── game_repository_impl.dart
```

### 3. **Presentation Layer** (UI & State)
```
presentation/
├── bloc/            # State management with BLoC
│   ├── game_bloc.dart (StressBloc)
│   ├── spinner_bloc.dart
│   ├── bubble_pop_bloc.dart
│   └── cube_bloc.dart
├── pages/           # Full screens
│   ├── home_screen.dart
│   ├── spinner_screen.dart
│   ├── bubble_pop_screen.dart
│   ├── cube_screen.dart
│   └── settings_screen.dart
└── widgets/         # Reusable components
    ├── fidget_spinner.dart
    ├── bubble_pop_game.dart
    ├── fidget_cube.dart
    ├── stress_meter.dart
    ├── game_mode_card.dart
    └── score_display.dart
```

### 4. **Core Layer** (Shared Utilities)
```
core/
├── constants/       # App configuration
│   └── app_constants.dart
├── di/              # Dependency injection
│   └── injection_container.dart
├── error/           # Error handling
│   └── failures.dart
├── services/        # Core services
│   ├── haptics_service.dart (Vibration)
│   ├── audio_service.dart (Sound)
│   ├── game_feedback_service.dart
│   └── notification_service.dart
├── theme/           # Theming
│   ├── app_theme.dart
│   └── theme_manager.dart
└── utils/           # Base classes
    └── usecase.dart
```

---

## 🚀 Getting Started

### Prerequisites
- **Flutter SDK** 3.0.0 or higher
- **Dart SDK** compatible with your Flutter version
- **Android SDK** for Android development
- **Xcode** for iOS development (macOS only)

### Installation

1. **Clone the repository:**
```bash
git clone https://github.com/jaredpillay/TapZen.git
cd TapZen
```

2. **Install dependencies:**
```bash
flutter pub get
```

3. **Configure Android (Optional - for notifications):**
   - Minimum API Level: 21
   - Target API Level: 34

4. **Run the app:**
```bash
flutter run
```

### Project Setup

After installation, the app initializes:
1. **Dependency Injection** - All services and repositories registered
2. **Audio Service** - Sound system initialized
3. **Notification Service** - Local notifications configured
4. **Theme System** - Material 3 theming applied

---

## 📦 Dependencies

### Core State Management
- **flutter_bloc** (^8.1.3) - BLoC pattern for state management
- **equatable** (^2.0.5) - Value equality for entities
- **dartz** (^0.10.1) - Either type for error handling

### Dependency Injection & Services
- **get_it** (^7.6.4) - Service Locator pattern
- **shared_preferences** (^2.2.2) - Local key-value storage
- **just_audio** (^0.9.36) - Audio playback for sound effects
- **flutter_local_notifications** (^16.3.0) - System notifications
- **timezone** (^0.9.4) - Timezone support for scheduling

### UI & Design
- **cupertino_icons** (^1.0.6) - iOS-style icons
- Material 3 (Built-in) - Modern Material Design

---

## 🎮 Game Logic

### Physics Simulation (Spinner)
```dart
// Swipe velocity calculation
velocity = dragDistance / timeDelta;

// Friction application (each frame)
velocity *= 0.98;

// Rotation update
rotation += velocity * 0.016; // ~60fps delta
```

### Stress Level Management
- **Spinner Spin**: -5 stress per spin
- **Bubble Pop**: -3 stress per bubble
- **Cube Interaction**: -2 stress per interaction
- **Minimum**: 0 (cannot go below)
- **Maximum**: 100 (stress ceiling)

### Animation Speeds
- **Bubble Pop**: 300ms scale animation
- **Cube Press**: 150ms scale animation
- **Stress Meter**: 800ms progress animation
- **Spinner**: 10s friction curve

---

## 🎯 Design Patterns

1. **Clean Architecture** - Separation of concerns across layers
2. **BLoC Pattern** - Event-driven state management
3. **Repository Pattern** - Data abstraction
4. **Use Case Pattern** - Encapsulated business logic
5. **Service Locator** - Dependency injection with GetIt
6. **Factory Pattern** - Widget and BLoC creation
7. **Functional Programming** - Either type for error handling
8. **Immutability** - Equatable for value objects

---

## 📱 Platform Support

- **Android** 5.0+ (API 21+)
- **iOS** 11.0+
- **Web** (experimental)

---

## 🔐 Permissions

### Android
- `VIBRATE` - For haptic feedback
- `INTERNET` (optional) - For future cloud features
- `RECORD_AUDIO` (optional) - For audio-based feedback

### iOS
- Notification permissions requested at runtime

---

## 🧪 Testing Strategy

### Unit Tests
- Test entities and value objects
- Test repository implementations
- Test use case business logic
- Mock dependencies with mocks

### Widget Tests
- Test individual widgets
- Verify state changes
- Test user interactions
- Check animations

### BLoC Tests
- Test event processing
- Verify state emissions
- Mock repositories and use cases

### Integration Tests
- Test complete user workflows
- Verify DI container setup
- Test navigation flows

---

## 📈 Future Enhancements

### UI/UX
- [ ] Advanced spinner graphics with particle effects
- [ ] Cube 3D rotation animations
- [ ] Particle effects for bubble pops
- [ ] Custom animation curves
- [ ] Dark mode theme variant

### Gameplay
- [ ] Daily challenges and streaks
- [ ] Achievement system with badges
- [ ] Leaderboard integration
- [ ] Multiplayer modes
- [ ] Custom sound profiles

### Technical
- [ ] Persistent data storage (Hive/SQLite)
- [ ] Cloud sync for statistics
- [ ] Analytics integration
- [ ] Advanced gesture recognition
- [ ] Accessibility features (TalkBack, VoiceOver)

### Feedback
- [ ] More haptic patterns
- [ ] Custom vibration profiles
- [ ] Sound customization
- [ ] Theme editor

---

## 🐛 Known Issues & Troubleshooting

### Audio Not Playing
- Check if sounds are in `assets/sounds/` directory
- Verify `pubspec.yaml` includes asset paths
- On Android, ensure audio permissions are granted

### Notifications Not Working
- Android: Verify notification channel creation
- iOS: Check notification permissions in Settings
- Test on physical device (not always reliable in emulator)

### Haptics Not Working
- Check device supports vibration
- Verify haptic intensity > 0% in settings
- Some devices require system-level vibration enabled

---

## 💡 Best Practices Used

1. ✅ Immutable data structures
2. ✅ Proper error handling with Either type
3. ✅ Dependency injection for loose coupling
4. ✅ Clear separation of concerns
5. ✅ Reusable widget components
6. ✅ Efficient state management
7. ✅ Responsive UI design
8. ✅ Accessibility considerations

---

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

## 👤 Author

**Jared Pillay**
- GitHub: [@jaredpillay](https://github.com/jaredpillay)
- Email: contact@jaredpillay.dev

---

## 🤝 Contributing

Contributions are welcome! Please follow the clean architecture patterns and ensure all new features include:
- Proper documentation
- Unit tests
- Widget tests
- Updated README

---

## 📞 Support

For issues, bugs, or feature requests, please create an issue on GitHub.

---

## 🙏 Acknowledgments

Built with Flutter and following Uncle Bob's Clean Architecture principles.

Special thanks to the Flutter community for amazing packages and documentation.

---

**Made with ❤️ for stress relief and fidget enthusiasts**

