// This file represents the expected directory structure for TapZen
// Generated: December 3, 2025

/**
 * PROJECT STRUCTURE
 * 
 * TapZen/
 * ├── lib/
 * │   ├── main.dart                              # App entry point
 * │   ├── core/                                  # Shared/Core layer
 * │   │   ├── constants/
 * │   │   │   └── app_constants.dart             # App-wide constants
 * │   │   ├── di/
 * │   │   │   └── injection_container.dart       # GetIt setup & Service Locator
 * │   │   ├── error/
 * │   │   │   └── failures.dart                  # Error handling (Failure classes)
 * │   │   ├── services/
 * │   │   │   ├── haptics_service.dart           # Device vibration/haptic feedback
 * │   │   │   ├── audio_service.dart             # Sound effect management
 * │   │   │   └── game_feedback_service.dart     # Combined haptics + audio
 * │   │   ├── theme/
 * │   │   │   └── app_theme.dart                 # Material 3 theming (Light/Dark)
 * │   │   └── utils/
 * │   │       └── usecase.dart                   # Base UseCase class
 * │   │
 * │   └── features/fidget_game/                  # Main feature module
 * │       ├── domain/                            # Business logic (entities, repositories, usecases)
 * │       │   ├── entities/
 * │       │   │   ├── stress_state.dart          # Stress level model (0-100)
 * │       │   │   ├── spinner_state.dart         # Spinner rotation & spin count
 * │       │   │   ├── bubble_pop_state.dart      # Bubble pop game state
 * │       │   │   └── cube_state.dart            # Cube with 6 interactive sides
 * │       │   │
 * │       │   ├── repositories/
 * │       │   │   ├── stress_repository.dart     # Abstract stress interface
 * │       │   │   ├── spinner_repository.dart    # Abstract spinner interface
 * │       │   │   ├── bubble_pop_repository.dart # Abstract bubble pop interface
 * │       │   │   └── cube_repository.dart       # Abstract cube interface
 * │       │   │
 * │       │   └── usecases/
 * │       │       ├── stress_usecases.dart       # DecreaseStress, GetStressState, etc.
 * │       │       ├── spinner_usecases.dart      # SpinSpinner, UpdateRotation, etc.
 * │       │       ├── bubble_pop_usecases.dart   # PopBubble, ResetBubbles, etc.
 * │       │       └── cube_usecases.dart         # InteractWithSide, ToggleSide, etc.
 * │       │
 * │       ├── data/                              # Data sources & implementations
 * │       │   ├── datasources/
 * │       │   │   └── game_local_data_source.dart # In-memory local storage
 * │       │   │
 * │       │   ├── models/
 * │       │   │   ├── stress_state_model.dart
 * │       │   │   ├── spinner_state_model.dart
 * │       │   │   ├── bubble_pop_state_model.dart
 * │       │   │   └── cube_state_model.dart
 * │       │   │
 * │       │   └── repositories/
 * │       │       └── game_repository_impl.dart   # Implementations of all repositories
 * │       │
 * │       └── presentation/                      # UI & State management
 * │           ├── bloc/
 * │           │   ├── game_bloc.dart             # StressBloc - manages stress state
 * │           │   ├── game_event.dart            # StressEvent classes
 * │           │   ├── game_state.dart            # StressBlocState classes
 * │           │   │
 * │           │   ├── spinner_bloc.dart          # SpinnerBloc
 * │           │   ├── spinner_event.dart
 * │           │   ├── spinner_state.dart
 * │           │   │
 * │           │   ├── bubble_pop_bloc.dart       # BubblePopBloc
 * │           │   ├── bubble_pop_event.dart
 * │           │   ├── bubble_pop_state.dart
 * │           │   │
 * │           │   ├── cube_bloc.dart             # CubeBloc
 * │           │   ├── cube_event.dart
 * │           │   └── cube_state.dart
 * │           │
 * │           ├── pages/
 * │           │   ├── home_screen.dart           # Mode selection screen
 * │           │   └── game_screen.dart           # Legacy/placeholder
 * │           │
 * │           └── widgets/
 * │               ├── game_mode_card.dart        # Mode selection cards
 * │               ├── score_display.dart         # Score display widget
 * │               ├── tap_button.dart            # Interactive button
 * │               ├── game_screen_content.dart   # Screen content wrapper
 * │               └── [game-mode-widgets]/       # Mode-specific widgets (TBD)
 * │
 * ├── test/                                      # Unit & Widget tests
 * ├── pubspec.yaml                               # Dependencies & configuration
 * ├── analysis_options.yaml                      # Linter rules
 * ├── .gitignore                                 # Git configuration
 * └── README.md                                  # Project documentation
 */

/**
 * ARCHITECTURE LAYERS
 * 
 * 1. DOMAIN LAYER (Business Logic)
 *    - Entities: Pure dart classes representing core models
 *    - Repositories: Abstract interfaces defining data operations
 *    - Use Cases: Business logic for each operation
 *    - Independence: No framework/plugin dependencies
 * 
 * 2. DATA LAYER (Data Management)
 *    - Models: Extend entities with serialization methods
 *    - Data Sources: Implement actual data fetching/storage
 *    - Repository Implementations: Implement domain repositories
 *    - Error Handling: Convert exceptions to Failures
 * 
 * 3. PRESENTATION LAYER (UI & State)
 *    - BLoCs: Manage state with flutter_bloc
 *    - Events: Actions triggered by user interaction
 *    - States: UI state snapshots
 *    - Widgets: Reusable UI components
 *    - Pages: Full screens with BLoC integration
 * 
 * 4. CORE LAYER (Shared Utilities)
 *    - Constants: App-wide configuration values
 *    - DI Container: Service Locator setup with GetIt
 *    - Theme: Consistent Material 3 theming
 *    - Services: Haptics, Audio, Feedback mechanisms
 *    - Utils: Base classes and utilities
 */

/**
 * DATA FLOW (BLoC Pattern)
 * 
 * User Interaction
 *   ↓
 * [Widget] calls BLoC.add(Event)
 *   ↓
 * [BLoC] receives event and calls use case
 *   ↓
 * [UseCase] calls repository.method()
 *   ↓
 * [Repository] processes business logic
 * (may call data source)
 *   ↓
 * Returns Either<Failure, Entity>
 *   ↓
 * [BLoC] emits new State
 *   ↓
 * [Widget] rebuilds with new state (via BlocBuilder)
 *   ↓
 * UI Updated
 */

/**
 * GAME MODES OVERVIEW
 * 
 * 1. FIDGET SPINNER
 *    - Swipe gestures for rotation
 *    - Glowing trails during spin
 *    - Physics-based deceleration
 *    - Haptic feedback on spin start
 *    - Spin counter & statistics
 * 
 * 2. FIDGET CUBE
 *    - 6 interactive sides
 *    - Action types: tap, toggle, slide
 *    - Visual feedback for each action
 *    - Individual side interaction counters
 *    - Haptic & audio feedback per action
 * 
 * 3. BUBBLE POP
 *    - Grid of 12 bubbles
 *    - Tap to pop with animation
 *    - Score calculation (10 pts per bubble)
 *    - Sound & vibration effects
 *    - Progress tracking
 * 
 * 4. STRESS METER
 *    - Global stress level (0-100)
 *    - Decreases while playing
 *    - Visual stress categories
 *    - Total play time tracking
 *    - Integration across all modes
 */

/**
 * DEPENDENCIES
 * 
 * Production:
 * - flutter_bloc: ^8.1.3        (State management)
 * - equatable: ^2.0.5           (Value equality)
 * - dartz: ^0.10.1              (Functional Either type)
 * - get_it: ^7.6.4              (Service Locator/DI)
 * 
 * Optional (commented in pubspec.yaml):
 * - just_audio: ^0.9.36         (Sound effects)
 * - flutter_local_notifications: ^16.3.0 (Break reminders)
 * 
 * Development:
 * - flutter_lints: ^3.0.0       (Lint rules)
 */

/**
 * TESTING STRATEGY
 * 
 * Unit Tests:
 * - Test entities, models, and their methods
 * - Test repository implementations
 * - Test use cases and business logic
 * 
 * Widget Tests:
 * - Test individual widgets in isolation
 * - Test widget state changes
 * 
 * BLoC Tests:
 * - Test event handling and state emissions
 * - Mock repositories and use cases
 * - Verify correct sequence of states
 * 
 * Integration Tests:
 * - Test full user workflows
 * - Verify DI container setup
 */

/**
 * DESIGN PATTERNS USED
 * 
 * 1. Clean Architecture
 *    - Separation of concerns
 *    - Dependency rule (inner layers independent)
 * 
 * 2. BLoC Pattern
 *    - Event-driven state management
 *    - Reactive programming
 * 
 * 3. Repository Pattern
 *    - Abstraction of data sources
 *    - Flexible data storage switching
 * 
 * 4. Service Locator (GetIt)
 *    - Dependency Injection
 *    - Loose coupling
 *    - Easy testing with mocks
 * 
 * 5. Use Case Pattern
 *    - Single responsibility
 *    - Reusable business logic
 * 
 * 6. Functional Programming
 *    - Either type for error handling
 *    - Immutable data structures
 *    - No null values (Either.left or Either.right)
 * 
 * 7. Factory Pattern
 *    - BLoC creation via factories
 *    - Singleton repositories
 */

/**
 * FUTURE ENHANCEMENTS
 * 
 * UI/UX:
 * - Customizable themes (Pastel, Neon, Wood)
 * - Advanced spinner graphics with trails
 * - Cube 3D rotation animations
 * - Particle effects for bubble pops
 * 
 * Features:
 * - Notification system for break reminders
 * - Daily challenges and achievements
 * - Sound profiles (disable/enable specific sounds)
 * - Leaderboard integration
 * - Statistics dashboard
 * - Export/share statistics
 * 
 * Technical:
 * - Persistent storage (SharedPreferences/Hive)
 * - Analytics integration
 * - Gesture recognition improvements
 * - Advanced physics simulation
 * - Accessibility enhancements
 */
