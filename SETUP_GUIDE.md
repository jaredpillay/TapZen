# TapZen Setup Guide

This guide will help you get TapZen running on your machine.

## 📋 Prerequisites

- **Flutter SDK**: 3.0.0 or higher ([Download](https://flutter.dev/docs/get-started/install))
- **Dart SDK**: Included with Flutter
- **Android Studio** or **VS Code** with Flutter extension
- **Android SDK**: For Android development (API 21+)
- **Xcode**: For iOS development (macOS only)

### Verify Flutter Installation

```bash
flutter --version
flutter doctor
```

The `flutter doctor` output should show no errors for platforms you want to develop.

---

## 🚀 Quick Start (5 minutes)

### Step 1: Clone the Repository
```bash
git clone https://github.com/jaredpillay/TapZen.git
cd TapZen
```

### Step 2: Install Dependencies
```bash
flutter pub get
```

### Step 3: Run the App
```bash
flutter run
```

If you have multiple devices, you can specify which one:
```bash
flutter devices                    # List available devices
flutter run -d <device_id>       # Run on specific device
```

---

## 📱 Running on Specific Platforms

### Android (Physical Device or Emulator)

1. **Connect a physical Android device** or **start an Android emulator**
2. Run:
```bash
flutter run
```

The app will be installed and launched automatically.

### iOS (Physical Device or Simulator)

```bash
cd ios
pod install
cd ..
flutter run
```

Or directly:
```bash
flutter run -d iphone
```

### Web (Chrome/Browser)

```bash
flutter run -d chrome
```

---

## 🔊 Audio Setup

The app uses these sound files (place in `assets/sounds/`):

1. **tap.mp3** - Cube tap/toggle sound (~200ms)
2. **pop.mp3** - Bubble pop sound (~150ms)  
3. **spin.mp3** - Spinner spin sound (~100ms)
4. **toggle.mp3** - Cube toggle switch sound (~100ms)

### Creating Placeholder Sounds

You have three options:

**Option A: Use Online Resources**
- Visit [Freesound.org](https://freesound.org) or [Zapsplat](https://www.zapsplat.com)
- Search for: "tap sound", "bubble pop", "click sound", "toggle sound"
- Download MP3 versions
- Place in `assets/sounds/`

**Option B: Create Simple Sounds (macOS/Linux)**
```bash
# Create 200ms tap sound (1000 Hz sine wave)
ffmpeg -f lavfi -i "sine=f=1000:d=0.2" -q:a 9 assets/sounds/tap.mp3

# Create 150ms pop sound (2000 Hz sine wave)
ffmpeg -f lavfi -i "sine=f=2000:d=0.15" -q:a 9 assets/sounds/pop.mp3

# Create 100ms spin sound (1500 Hz sine wave)
ffmpeg -f lavfi -i "sine=f=1500:d=0.1" -q:a 9 assets/sounds/spin.mp3

# Create 100ms toggle sound (800 Hz sine wave)
ffmpeg -f lavfi -i "sine=f=800:d=0.1" -q:a 9 assets/sounds/toggle.mp3
```

**Option C: Use Built-in iOS/Android Sounds**
The app gracefully handles missing sounds with try-catch blocks. You can skip this step for testing.

### Verify Audio Works

1. Open Settings in the app
2. Toggle "Sound Effects" ON
3. Try playing a game mode (you should hear sounds)
4. If no sound, check:
   - Device volume is on
   - Sound Effects are enabled in Settings
   - Sound files are in `assets/sounds/`
   - Run `flutter pub get` after adding files

---

## 🔐 Android-Specific Setup

### Enable Notifications

1. Target API Level: 34+ (defined in `android/app/build.gradle`)
2. Permissions automatically added to `AndroidManifest.xml`:
   - `VIBRATE` - For haptics
   - `POST_NOTIFICATIONS` - For break reminders

### Haptics on Android

- Physical devices: Haptics will work automatically
- Emulators: Some emulators support haptic feedback; configure in emulator settings

---

## 🍎 iOS-Specific Setup

### Build Configuration

1. Minimum iOS version: 11.0 (defined in `ios/Podfile`)
2. CocoaPods will install dependencies automatically

### Request Notification Permissions

When you first open Settings, iOS will prompt for notification permissions.

### Run on Physical Device

```bash
flutter run -d <device_id>
```

You may need to sign the app with your Apple ID:
1. Open `ios/Runner.xcworkspace` in Xcode
2. Select signing team
3. Build

---

## 🧪 Testing the App

### Test Each Game Mode

1. **Spinner Mode**
   - Swipe left/right across the spinner
   - Watch stress meter decrease
   - Check that spin counter increments

2. **Bubble Pop Mode**
   - Tap each bubble to pop them
   - All 12 should pop and trigger animations
   - Score should show: 120 (12 × 10)

3. **Cube Mode**
   - Tap each colored side
   - Feel haptic feedback (if device supports it)
   - Interaction counter should increment

### Test Settings

1. **Theme Selector**
   - Tap each theme card
   - App colors should update
   - Return to game screens to see theme applied

2. **Haptic Intensity**
   - Adjust slider 0-100%
   - At 0%, no vibration
   - At 100%, maximum vibration
   - Test in Cube mode for best feedback

3. **Sound Effects**
   - Toggle ON/OFF
   - Play games to verify sound changes
   - Requires sound files in `assets/sounds/`

4. **Break Reminders**
   - Toggle ON/OFF
   - Wait for scheduled notification (hourly)
   - May not work on emulator; test on physical device

---

## 🐛 Troubleshooting

### App Won't Run
```bash
# Clear build cache
flutter clean

# Get dependencies again
flutter pub get

# Run with verbose output to see errors
flutter run -v
```

### No Sound Effects
- Check if `assets/sounds/` directory exists
- Verify MP3 files are in the correct directory
- Run `flutter pub get` to rebuild asset bundles
- Check device volume settings
- Disable sound in Settings and re-enable to reset

### Haptics Not Working
- Physical device required (doesn't work on many emulators)
- Check haptic intensity in Settings (should be > 0%)
- Verify device has vibration motor enabled
- Restart app if haptics suddenly stop working

### Notifications Not Working
- Physical device recommended (emulator support varies)
- iOS: Check notification permissions in Settings > Notifications > TapZen
- Android: Verify POST_NOTIFICATIONS permission granted
- Try toggling "Break Reminders" OFF/ON in Settings
- Ensure `flutter_local_notifications` initialized at startup

### Hot Reload Issues
```bash
# If hot reload doesn't work
flutter run

# Or full app restart
# (Stop the running app and run again)
```

---

## 📊 Verifying Installation

After running `flutter pub get`, verify these packages installed:

```bash
flutter pub deps
```

Should include:
- ✅ flutter_bloc 8.1.3+
- ✅ equatable 2.0.5+
- ✅ dartz 0.10.1+
- ✅ get_it 7.6.4+
- ✅ just_audio 0.9.36+
- ✅ flutter_local_notifications 16.3.0+
- ✅ timezone 0.9.4+
- ✅ shared_preferences 2.2.2+

---

## 🔄 Updating Dependencies

To keep dependencies up to date:

```bash
# Check for outdated packages
flutter pub outdated

# Update all packages to latest compatible versions
flutter pub upgrade

# Update specific package
flutter pub upgrade package_name
```

---

## 📚 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Flutter BLoC Library](https://bloclibrary.dev)
- [Clean Architecture Guide](https://resocoder.com/flutter-clean-architecture)
- [Just Audio Package](https://pub.dev/packages/just_audio)
- [Flutter Local Notifications](https://pub.dev/packages/flutter_local_notifications)

---

## ✅ Next Steps After Setup

1. ✅ Run `flutter pub get` - Install dependencies
2. ✅ Add sound files to `assets/sounds/` - (Optional but recommended)
3. ✅ Run `flutter run` - Launch the app
4. ✅ Test all game modes - Spinner, Bubble Pop, Cube
5. ✅ Customize settings - Themes, haptics, sounds, notifications
6. ✅ Enjoy your fidget game! 🎮

---

## 🆘 Getting Help

If you encounter issues:

1. **Check Flutter Installation**
   ```bash
   flutter doctor -v
   ```

2. **Review Error Messages**
   - Run with verbose output: `flutter run -v`
   - Look for specific error hints

3. **Clean and Rebuild**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

4. **Consult Documentation**
   - Check README.md for feature details
   - Review ARCHITECTURE.md for code structure
   - Check package documentation links above

5. **Create an Issue**
   - Open an issue on GitHub with:
     - Flutter version (`flutter --version`)
     - Device/emulator details
     - Error output (`flutter run -v`)
     - Steps to reproduce

---

**Happy Fidgeting! 🎮✨**
