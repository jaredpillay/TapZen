# TapZen Developer Documentation

Complete technical documentation for developers working with the TapZen codebase.

---

## 📋 Table of Contents

1. [Project Structure](#project-structure)
2. [Code Organization](#code-organization)
3. [Key Classes & Methods](#key-classes--methods)
4. [State Management with BLoC](#state-management-with-bloc)
5. [Adding New Features](#adding-new-features)
6. [Testing Guide](#testing-guide)
7. [Performance Tips](#performance-tips)
8. [Deployment](#deployment)

---

## 📁 Project Structure

```
TapZen/
├── lib/
│   ├── core/                          # Shared resources
│   │   ├── constants/
│   │   │   └── app_constants.dart     # Global constants
│   │   ├── di/
│   │   │   └── injection_container.dart # GetIt setup
│   │   ├── error/
│   │   │   └── failures.dart          # Error handling
│   │   ├── services/
│   │   │   ├── audio_service.dart     # Sound effects
│   │   │   ├── haptics_service.dart   # Vibration
│   │   │   ├── game_feedback_service.dart # Unified feedback
│   │   │   └── notification_service.dart # Break reminders
│   │   └── theme/
│   │       ├── app_theme.dart         # Theme definitions
│   │       └── theme_manager.dart     # 3 theme schemes
│   │
│   ├── features/
│   │   └── fidget_game/
│   │       ├── data/                  # Data layer
│   │       │   ├── datasources/
│   │       │   │   └── game_local_data_source.dart
│   │       │   ├── models/
│   │       │   │   ├── stress_state_model.dart
│   │       │   │   ├── spinner_state_model.dart
│   │       │   │   ├── bubble_pop_state_model.dart
│   │       │   │   └── cube_state_model.dart
│   │       │   └── repositories/
│   │       │       └── game_repository_impl.dart
│   │       │
│   │       ├── domain/                # Business logic layer
│   │       │   ├── entities/
│   │       │   │   ├── stress_state.dart
│   │       │   │   ├── spinner_state.dart
│   │       │   │   ├── bubble_pop_state.dart
│   │       │   │   └── cube_state.dart
│   │       │   ├── repositories/
│   │       │   │   ├── stress_repository.dart
│   │       │   │   ├── spinner_repository.dart
│   │       │   │   ├── bubble_pop_repository.dart
│   │       │   │   └── cube_repository.dart
│   │       │   └── usecases/
│   │       │       ├── stress_usecases.dart
│   │       │       ├── spinner_usecases.dart
│   │       │       ├── bubble_pop_usecases.dart
│   │       │       └── cube_usecases.dart
│   │       │
│   │       └── presentation/          # UI layer
│   │           ├── bloc/
│   │           │   ├── game_bloc.dart (StressBloc)
│   │           │   ├── spinner_bloc.dart
│   │           │   ├── bubble_pop_bloc.dart
│   │           │   └── cube_bloc.dart
│   │           ├── pages/
│   │           │   ├── home_screen.dart
│   │           │   ├── spinner_screen.dart
│   │           │   ├── bubble_pop_screen.dart
│   │           │   ├── cube_screen.dart
│   │           │   └── settings_screen.dart
│   │           └── widgets/
│   │               ├── fidget_spinner.dart
│   │               ├── bubble_pop_game.dart
│   │               ├── fidget_cube.dart
│   │               ├── stress_meter.dart
│   │               ├── game_mode_card.dart
│   │               └── score_display.dart
│   │
│   └── main.dart                      # App entry point
│
├── assets/
│   ├── sounds/                        # Sound effect files (optional)
│   │   ├── tap.mp3
│   │   ├── pop.mp3
│   │   ├── spin.mp3
│   │   └── toggle.mp3
│   └── images/                        # Image assets
│
├── test/                              # Unit & widget tests
│   └── [test files]
│
├── pubspec.yaml                       # Dependencies
├── analysis_options.yaml              # Lint rules
├── ARCHITECTURE.md                    # Architecture overview
├── README.md                          # User documentation
├── SETUP_GUIDE.md                     # Installation guide
└── DEVELOPER_GUIDE.md                 # This file
```

---

## 🏗️ Code Organization

### Layer Responsibilities

#### **Domain Layer** (Purely Dart, No Flutter)
- Defines business entities
- Declares repository interfaces
- Implements use cases (business logic)
- No dependencies on Flutter or external packages
- Completely testable and framework-agnostic

#### **Data Layer** (Data Management)
- Implements repository interfaces from domain
- Manages data sources (local storage, API, etc.)
- Converts between models and entities
- Handles caching and data persistence
- Mocks dependencies from domain layer

#### **Presentation Layer** (UI)
- Implements UI screens and widgets
- Manages state with BLoC
- Handles user interactions
- Displays data from domain layer
- Calls use cases from domain layer

### Dependency Flow

```
Presentation → Domain → Data
     ↓           ↓        ↓
   BLoC/UI  Entities  Models/Storage
```

---

## 🔑 Key Classes & Methods

### Audio Service

```dart
class AudioService {
  // Singleton instance
  static final AudioService _instance = AudioService._internal();
  
  factory AudioService() => _instance;
  
  // Initialize audio player
  static Future<void> initialize() async {
    await _instance._audioPlayer.setAsset('assets/sounds/tap.mp3');
  }
  
  // Play sounds
  Future<void> playTapSound() async {
    try {
      await _audioPlayer.play(AssetSource('sounds/tap.mp3'));
    } catch (e) {
      print('Error playing tap sound: $e');
    }
  }
  
  // Volume control (0.0 - 1.0)
  Future<void> setVolume(double volume) async {
    volume = volume.clamp(0.0, 1.0);
    await _audioPlayer.setVolume(volume);
  }
}
```

**Usage:**
```dart
final audioService = AudioService();
await audioService.initialize();
await audioService.playTapSound();
await audioService.setVolume(0.8);
```

### Haptics Service

```dart
class HapticsService {
  // Light vibration for taps
  static Future<void> lightImpact() async {
    await HapticFeedback.lightImpact();
  }
  
  // Medium vibration for interactions
  static Future<void> mediumImpact() async {
    await HapticFeedback.mediumImpact();
  }
  
  // Heavy vibration for important events
  static Future<void> heavyImpact() async {
    await HapticFeedback.heavyImpact();
  }
  
  // Vibration pattern
  static Future<void> selectionClick() async {
    await HapticFeedback.selectionClick();
  }
}
```

**Usage:**
```dart
await HapticsService.lightImpact();  // Tap feedback
await HapticsService.mediumImpact(); // Toggle feedback
```

### Game Feedback Service

```dart
class GameFeedbackService {
  final AudioService _audioService;
  final double hapticIntensity;
  
  // Unified feedback for spinner spin
  Future<void> onSpinnerSpin() async {
    await _audioService.playSpinSound();
    if (hapticIntensity > 0) {
      await HapticFeedback.lightImpact();
    }
  }
  
  // Unified feedback for bubble pop
  Future<void> onBubblePop() async {
    await _audioService.playPopSound();
    if (hapticIntensity > 0) {
      await HapticFeedback.heavyImpact();
    }
  }
}
```

### Notification Service

```dart
class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin = 
    FlutterLocalNotificationsPlugin();
  
  // Initialize notification system
  static Future<void> initialize() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    
    await _plugin.initialize(
      InitializationSettings(android: androidSettings, iOS: iosSettings),
    );
  }
  
  // Schedule hourly break reminder
  static Future<void> scheduleBreakReminder(int hourInterval) async {
    final tz.TZDateTime scheduledDate = tz.TZDateTime.now()
        .add(Duration(hours: hourInterval));
    
    await _plugin.zonedSchedule(
      0,
      'Time for a break! 🎮',
      'Tap to fidget with TapZen',
      scheduledDate,
      const NotificationDetails(
        android: AndroidNotificationDetails(...),
        iOS: DarwinNotificationDetails(...),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }
}
```

### Theme Manager

```dart
enum AppThemeMode { pastel, neon, wood }

class TapZenThemes {
  static ThemeData buildTheme(AppColorScheme colorScheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: colorScheme.primary,
        secondary: colorScheme.secondary,
        tertiary: colorScheme.accent,
      ),
      scaffoldBackgroundColor: colorScheme.background,
      // ... button styles, card themes, etc.
    );
  }
  
  // Pre-built themes
  static ThemeData pastelTheme([bool isDark = false]) =>
    buildTheme(AppColorScheme.pastelLight);
    
  static ThemeData neonTheme([bool isDark = false]) =>
    buildTheme(AppColorScheme.neonLight);
    
  static ThemeData woodTheme([bool isDark = false]) =>
    buildTheme(AppColorScheme.woodLight);
}
```

---

## 🎯 State Management with BLoC

### BLoC Structure

Each game mode has its own BLoC:

```dart
// Example: SpinnerBloc
class SpinnerBloc extends Bloc<SpinnerEvent, SpinnerState> {
  final SpinnerUseCase _useCase;
  
  SpinnerBloc({required SpinnerUseCase useCase})
      : _useCase = useCase,
        super(const SpinnerState.initial()) {
    // Register event handlers
    on<StartSpinEvent>(_onStartSpin);
    on<StopSpinEvent>(_onStopSpin);
    on<UpdateSpinCountEvent>(_onUpdateSpinCount);
  }
  
  Future<void> _onStartSpin(
    StartSpinEvent event,
    Emitter<SpinnerState> emit,
  ) async {
    emit(state.copyWith(isSpinning: true));
    
    // Call use case
    final result = await _useCase.recordSpin(
      velocity: event.velocity,
      timestamp: DateTime.now(),
    );
    
    result.fold(
      (failure) => emit(state.copyWith(error: failure.toString())),
      (spinnerState) => emit(state.copyWith(
        spinCount: spinnerState.spinCount,
        totalScore: spinnerState.totalScore,
        isSpinning: false,
      )),
    );
  }
}

// Events
sealed class SpinnerEvent {}
class StartSpinEvent extends SpinnerEvent {
  final double velocity;
  StartSpinEvent(this.velocity);
}

// States
class SpinnerState {
  final int spinCount;
  final double totalScore;
  final bool isSpinning;
  final String? error;
  
  const SpinnerState({
    required this.spinCount,
    required this.totalScore,
    required this.isSpinning,
    this.error,
  });
  
  factory SpinnerState.initial() =>
    const SpinnerState(spinCount: 0, totalScore: 0, isSpinning: false);
  
  SpinnerState copyWith({
    int? spinCount,
    double? totalScore,
    bool? isSpinning,
    String? error,
  }) => SpinnerState(
    spinCount: spinCount ?? this.spinCount,
    totalScore: totalScore ?? this.totalScore,
    isSpinning: isSpinning ?? this.isSpinning,
    error: error,
  );
}
```

### Using BLoC in Widgets

```dart
class SpinnerScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SpinnerBloc, SpinnerState>(
      builder: (context, state) {
        return Column(
          children: [
            Text('Spins: ${state.spinCount}'),
            FidgetSpinner(
              onSpin: (velocity) {
                context.read<SpinnerBloc>()
                  .add(StartSpinEvent(velocity));
              },
            ),
            if (state.error != null)
              Text('Error: ${state.error}'),
          ],
        );
      },
    );
  }
}
```

---

## ✨ Adding New Features

### Example: Add Multiplayer Mode

1. **Create Domain Layer**

```dart
// domain/entities/multiplayer_state.dart
class MultiplayerState {
  final String gameId;
  final List<Player> players;
  final int currentRound;
  
  MultiplayerState({
    required this.gameId,
    required this.players,
    required this.currentRound,
  });
}

// domain/usecases/multiplayer_usecases.dart
class StartMultiplayerGameUseCase implements UseCase<MultiplayerState, NoParams> {
  final MultiplayerRepository repository;
  
  @override
  Future<Either<Failure, MultiplayerState>> call(NoParams params) async {
    return await repository.startGame();
  }
}
```

2. **Create Data Layer**

```dart
// data/models/multiplayer_state_model.dart
class MultiplayerStateModel extends MultiplayerState {
  const MultiplayerStateModel({/* ... */});
  
  factory MultiplayerStateModel.fromJson(Map<String, dynamic> json) {
    // Deserialization logic
  }
  
  Map<String, dynamic> toJson() {
    // Serialization logic
  }
}

// data/repositories/multiplayer_repository_impl.dart
class MultiplayerRepositoryImpl implements MultiplayerRepository {
  final MultiplayerDataSource dataSource;
  
  @override
  Future<Either<Failure, MultiplayerState>> startGame() async {
    try {
      final result = await dataSource.initializeGame();
      return Right(result);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
```

3. **Create Presentation Layer**

```dart
// presentation/bloc/multiplayer_bloc.dart
class MultiplayerBloc extends Bloc<MultiplayerEvent, MultiplayerState> {
  // BLoC implementation
}

// presentation/pages/multiplayer_screen.dart
class MultiplayerScreen extends StatelessWidget {
  // Screen implementation
}
```

4. **Register in Dependency Injection**

```dart
// core/di/injection_container.dart
Future<void> init() async {
  // Register multiplayer dependencies
  getIt.registerSingleton<MultiplayerRepository>(
    MultiplayerRepositoryImpl(dataSource: getIt()),
  );
  
  getIt.registerSingleton<StartMultiplayerGameUseCase>(
    StartMultiplayerGameUseCase(repository: getIt()),
  );
  
  getIt.registerSingleton<MultiplayerBloc>(
    MultiplayerBloc(useCase: getIt()),
  );
}
```

5. **Add Routing**

```dart
// main.dart
routes: {
  '/multiplayer': (context) => const MultiplayerScreen(),
}
```

---

## 🧪 Testing Guide

### Unit Testing Domain Layer

```dart
// test/features/fidget_game/domain/usecases/stress_usecases_test.dart
void main() {
  late MockStressRepository mockRepository;
  late IncreaseStressUseCase useCase;
  
  setUp(() {
    mockRepository = MockStressRepository();
    useCase = IncreaseStressUseCase(mockRepository);
  });
  
  test('should return stress state when increasing stress', () async {
    // Arrange
    const stressIncrease = 10;
    final tStressState = StressState(level: 50);
    
    when(mockRepository.increaseStress(stressIncrease))
        .thenAnswer((_) async => Right(tStressState));
    
    // Act
    final result = await useCase(stressIncrease);
    
    // Assert
    expect(result, Right(tStressState));
    verify(mockRepository.increaseStress(stressIncrease));
  });
}
```

### Widget Testing

```dart
// test/features/fidget_game/presentation/widgets/stress_meter_test.dart
void main() {
  testWidgets('StressMeterWidget displays stress level', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StressMeterWidget(stressLevel: 50),
        ),
      ),
    );
    
    expect(find.byType(StressMeterWidget), findsOneWidget);
    expect(find.text('Stressed 😟'), findsOneWidget);
  });
}
```

### BLoC Testing

```dart
// test/features/fidget_game/presentation/bloc/stress_bloc_test.dart
void main() {
  late MockStressUseCase mockUseCase;
  late StressBloc stressBloc;
  
  setUp(() {
    mockUseCase = MockStressUseCase();
    stressBloc = StressBloc(useCase: mockUseCase);
  });
  
  blocTest<StressBloc, StressState>(
    'emits [StressState] when IncreaseStressEvent is added',
    build: () => stressBloc,
    act: (bloc) => bloc.add(IncreaseStressEvent(amount: 10)),
    expect: () => [
      StressState(level: 10),
    ],
  );
}
```

### Running Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/features/fidget_game/domain/usecases/stress_usecases_test.dart

# Run with coverage
flutter test --coverage
```

---

## ⚡ Performance Tips

### 1. **Use const Constructors**
```dart
// Good ✅
const SizedBox(width: 8, height: 8)

// Avoid ❌
SizedBox(width: 8, height: 8)
```

### 2. **Optimize Animations**
```dart
// Use SingleTickerProviderStateMixin for single animation
class MyWidget extends State<MyStatefulWidget> 
    with SingleTickerProviderStateMixin {
  // Only one animation controller
}

// Use TickerProviderStateMixin for multiple animations
class MyWidget extends State<MyStatefulWidget> 
    with TickerProviderStateMixin {
  // Multiple animation controllers
}
```

### 3. **Lazy Load Widgets**
```dart
// Build only visible widgets
ListView.builder(
  itemCount: 1000,
  itemBuilder: (context, index) => CustomItem(index: index),
)
```

### 4. **Cache Network Images**
```dart
// If using network images in future
CachedNetworkImage(
  imageUrl: 'https://example.com/image.png',
  cacheManager: CustomCacheManager.instance,
)
```

### 5. **Profile Your App**
```bash
# Run with performance profiling
flutter run --profile

# Use DevTools
flutter pub global activate devtools
devtools
```

---

## 📦 Deployment

### Android Deployment

1. **Build APK**
```bash
flutter build apk --release
```

2. **Build AAB (Google Play)**
```bash
flutter build appbundle --release
```

3. **Sign Application**
   - Follow [official Flutter documentation](https://flutter.dev/docs/deployment/android)

### iOS Deployment

1. **Build for iOS**
```bash
flutter build ios --release
```

2. **Archive and Upload**
   - Open `ios/Runner.xcworkspace` in Xcode
   - Product → Archive
   - Distribute App
   - Follow TestFlight/App Store Connect wizard

### Web Deployment

1. **Build Web**
```bash
flutter build web --release
```

2. **Deploy to Firebase Hosting**
```bash
firebase deploy --only hosting
```

---

## 📖 Code Style Guide

### Naming Conventions

- **Files**: `snake_case` (e.g., `stress_meter.dart`)
- **Classes**: `PascalCase` (e.g., `StressMeterWidget`)
- **Methods/Variables**: `camelCase` (e.g., `updateStress()`)
- **Constants**: `camelCase` (e.g., `const maxStressLevel = 100`)
- **Privates**: `_leadingUnderscore` (e.g., `_calculateStress()`)

### Code Example

```dart
/// Represents the current stress level of the user
class StressState extends Equatable {
  /// The stress level (0-100)
  final int level;
  
  /// The timestamp when stress was recorded
  final DateTime timestamp;
  
  const StressState({
    required this.level,
    required this.timestamp,
  });
  
  /// Get the stress category based on level
  String get category {
    if (level < 25) return 'Relaxed';
    if (level < 50) return 'Calm';
    if (level < 75) return 'Stressed';
    return 'Very Stressed';
  }
  
  /// Create a copy of this state with modified values
  StressState copyWith({
    int? level,
    DateTime? timestamp,
  }) => StressState(
    level: level ?? this.level,
    timestamp: timestamp ?? this.timestamp,
  );
  
  @override
  List<Object> get props => [level, timestamp];
}
```

---

## 🔗 Useful Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [BLoC Library](https://bloclibrary.dev)
- [Clean Architecture](https://resocoder.com/flutter-clean-architecture)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [GetIt Documentation](https://pub.dev/packages/get_it)

---

**Last Updated**: 2024
**Version**: 1.0.0
**Maintainer**: TapZen Team
