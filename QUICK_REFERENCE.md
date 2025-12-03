# TapZen Quick Reference

Quick lookup guide for common tasks and APIs.

## 🚀 Quick Start Commands

```bash
# Initialize project
flutter pub get

# Run app
flutter run

# Run on specific device
flutter run -d <device_id>

# Clean and rebuild
flutter clean && flutter pub get && flutter run

# Build for release
flutter build apk --release        # Android
flutter build ios --release        # iOS
flutter build web --release        # Web

# Run tests
flutter test

# Profile performance
flutter run --profile
```

## 🎮 Game Mode Routes

```dart
// Navigation
Navigator.pushNamed(context, '/spinner');     // Fidget Spinner
Navigator.pushNamed(context, '/cube');        // Fidget Cube
Navigator.pushNamed(context, '/bubbles');     // Bubble Pop
Navigator.pushNamed(context, '/settings');    // Settings
```

## 🔊 Audio Usage

```dart
final audioService = AudioService();

// Play sounds
await audioService.playTapSound();      // Cube tap
await audioService.playPopSound();      // Bubble pop
await audioService.playSpinSound();     // Spinner spin
await audioService.playToggleSound();   // Cube toggle

// Volume control (0.0 - 1.0)
await audioService.setVolume(0.8);
```

## 📳 Haptics Usage

```dart
// Light vibration
await HapticFeedback.lightImpact();

// Medium vibration
await HapticFeedback.mediumImpact();

// Heavy vibration
await HapticFeedback.heavyImpact();

// Selection click
await HapticFeedback.selectionClick();
```

## 🔔 Notifications Usage

```dart
// Initialize (called in main.dart)
await NotificationService.initialize();

// Schedule hourly break reminder
await NotificationService.scheduleBreakReminder(1);

// Show instant notification
await NotificationService.showInstantNotification(
  'Title',
  'Body text',
);

// Toggle notifications
await NotificationService.setBreakRemindersEnabled(true);
```

## 🎨 Theme Usage

```dart
// Get current theme
ThemeData theme = context.theme;

// Access colors
final primary = context.theme.primaryColor;
final secondary = context.theme.colorScheme.secondary;

// Switch theme
context.read<MyApp>()._changeTheme(AppThemeMode.neon);

// Available themes
TapZenThemes.pastelTheme()    // Soft colors
TapZenThemes.neonTheme()      // Vibrant colors
TapZenThemes.woodTheme()      // Earthy colors
```

## 💾 Local Storage

```dart
import 'package:shared_preferences/shared_preferences.dart';

final prefs = await SharedPreferences.getInstance();

// Save data
await prefs.setString('key', 'value');
await prefs.setInt('score', 100);
await prefs.setBool('sound_enabled', true);
await prefs.setDouble('haptic_intensity', 0.8);

// Read data
String? value = prefs.getString('key');
int? score = prefs.getInt('score');
bool? soundEnabled = prefs.getBool('sound_enabled') ?? true;
double intensity = prefs.getDouble('haptic_intensity') ?? 1.0;

// Remove data
await prefs.remove('key');

// Clear all
await prefs.clear();
```

## 🎯 Stress Level Management

```dart
// Stress decreases based on game mode:
// Spinner:    -5 per spin
// Bubble Pop: -3 per bubble
// Cube:       -2 per interaction

// Stress level formula
int newStress = (currentStress - decrease).clamp(0, 100);

// Stress categories
0-25    → Relaxed 😌
25-50   → Calm 🙂
50-75   → Stressed 😟
75-100  → Very Stressed 😰
```

## 📱 Widget Shortcuts

```dart
// Fidget Spinner
FidgetSpinner(
  onSpin: (velocity) { /* handle spin */ },
)

// Fidget Cube
FidgetCube(
  onInteraction: () { /* handle interaction */ },
)

// Bubble Pop
BubblePopGame(
  onBubblePop: (index) { /* handle pop */ },
)

// Stress Meter
StressMeterWidget(
  stressLevel: 50,
)

// Game Mode Card
GameModeCard(
  title: 'Spinner',
  description: 'Swipe to spin',
  onTap: () => Navigator.pushNamed(context, '/spinner'),
)
```

## 🏗️ BLoC Pattern

```dart
// Listen to state changes
BlocBuilder<MyBloc, MyState>(
  builder: (context, state) => Text(state.value),
)

// Get BLoC instance
context.read<MyBloc>()

// Add event
context.read<MyBloc>().add(MyEvent());

// Listen to events (outside widgets)
BlocListener<MyBloc, MyState>(
  listener: (context, state) { /* react to change */ },
  child: MyWidget(),
)

// Combine both
BlocConsumer<MyBloc, MyState>(
  builder: (context, state) => MyWidget(),
  listener: (context, state) { /* react to change */ },
)
```

## 🔍 Debugging Tips

```bash
# Show all logs
flutter run -v

# Run in debug mode
flutter run -d <device_id>

# Use Flutter DevTools
flutter pub global activate devtools
devtools

# Check device logs
flutter logs

# Show frame rate overlay
flutter run --show-test-device-banner

# Profile memory
flutter run --profile
```

## 📊 Performance Checklist

- [ ] Use `const` constructors
- [ ] Implement `SingleChildScrollView` for long lists
- [ ] Use `ListView.builder` for large lists
- [ ] Cache images and assets
- [ ] Minimize rebuild with `BlocBuilder` selectors
- [ ] Profile with DevTools
- [ ] Test on physical device
- [ ] Monitor frame rate (aim for 60 FPS)

## 🐛 Common Issues & Fixes

| Issue | Solution |
|-------|----------|
| No sound | Check `assets/sounds/` directory, verify files exist |
| No haptics | Physical device required, check haptic intensity > 0% |
| BLoC not updating | Verify `Equatable` props include all variables |
| Navigation not working | Ensure route name matches in `main.dart` |
| Theme not updating | Call `_changeTheme()` and rebuild with `setState()` |
| Notifications disabled | Check `flutter_local_notifications` initialization |

## 📚 File Quick Reference

| File | Purpose |
|------|---------|
| `main.dart` | App entry point, routing, theme setup |
| `theme_manager.dart` | Theme definitions (Pastel, Neon, Wood) |
| `audio_service.dart` | Sound effect playback |
| `game_feedback_service.dart` | Unified haptic + audio feedback |
| `notification_service.dart` | Break reminders & notifications |
| `fidget_spinner.dart` | Spinner widget with physics |
| `bubble_pop_game.dart` | Bubble pop grid widget |
| `fidget_cube.dart` | Cube widget with 6 sides |
| `stress_meter.dart` | Animated stress level indicator |
| `home_screen.dart` | Mode selection landing page |
| `settings_screen.dart` | Settings UI (themes, haptics, sounds) |
| `spinner_screen.dart` | Spinner game screen |
| `bubble_pop_screen.dart` | Bubble pop game screen |
| `cube_screen.dart` | Cube game screen |

## 🔐 Key Permissions

```xml
<!-- Android (AndroidManifest.xml) -->
<uses-permission android:name="android.permission.VIBRATE" />
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />

<!-- iOS (Info.plist) - Added via flutter_local_notifications -->
NSUserNotificationUsageDescription
NSLocalNotificationUsageDescription
```

## 📈 Stress Formula

```dart
// Stress change on interaction
stressLevel = (stressLevel - decreaseAmount).clamp(0, 100);

// Spinner decrease: 5 per spin at 60fps
// 60 spins/min × 5 points = 300 points/min

// Bubble decrease: 3 per bubble
// 12 bubbles = 36 points per level

// Cube decrease: 2 per interaction
// ~120 interactions/min = 240 points/min
```

## 🎨 Color Palette Reference

### Pastel Theme
- Primary: `#B8E6F5` (Light Blue)
- Secondary: `#FFC7E1` (Soft Pink)
- Accent: `#D5F4E6` (Mint Green)

### Neon Theme
- Primary: `#00FF88` (Neon Green)
- Secondary: `#FF006E` (Hot Pink)
- Accent: `#00D9FF` (Cyan)

### Wood Theme
- Primary: `#A0522D` (Sienna)
- Secondary: `#8B4513` (Saddle Brown)
- Accent: `#D2B48C` (Tan)

## ⚙️ Configuration Constants

```dart
// From app_constants.dart
const String appName = 'TapZen';
const String appVersion = '1.0.0';

// Stress mechanics
const int maxStressLevel = 100;
const int minStressLevel = 0;
const int spinnerStressDecrease = 5;
const int bubblePopStressDecrease = 3;
const int cubeStressDecrease = 2;

// Animation durations
const Duration bubblePopAnimationDuration = Duration(milliseconds: 300);
const Duration cubePressDuration = Duration(milliseconds: 150);
const Duration stressMeterAnimationDuration = Duration(milliseconds: 800);

// Spinner physics
const double spinnerFriction = 0.98;
const double spinnerMinVelocity = 2.0;
```

## 📖 Documentation Links

- **README.md** - User guide & features
- **SETUP_GUIDE.md** - Installation & troubleshooting
- **DEVELOPER_GUIDE.md** - Technical documentation
- **ARCHITECTURE.md** - Architecture overview
- **pubspec.yaml** - Dependencies
- **analysis_options.yaml** - Code quality rules

---

**Last Updated**: 2024 | **Version**: 1.0.0
