import 'package:flutter/material.dart';
import 'core/di/injection_container.dart' as di;
import 'core/theme/theme_manager.dart';
import 'core/services/audio_service.dart';
import 'core/services/notification_service.dart';
import 'features/fidget_game/presentation/pages/home_screen.dart';
import 'features/fidget_game/presentation/pages/game_screen.dart';
import 'features/fidget_game/presentation/pages/spinner_screen.dart';
import 'features/fidget_game/presentation/pages/bubble_pop_screen.dart';
import 'features/fidget_game/presentation/pages/cube_screen.dart';
import 'features/fidget_game/presentation/pages/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  await AudioService.initialize();
  await NotificationService.initialize();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  AppThemeMode _currentTheme = AppThemeMode.pastel;

  void _changeTheme(AppThemeMode theme) {
    setState(() {
      _currentTheme = theme;
    });
  }

  @override
  Widget build(BuildContext context) {
    ThemeData currentTheme;
    switch (_currentTheme) {
      case AppThemeMode.pastel:
        currentTheme = TapZenThemes.pastelTheme(false);
        break;
      case AppThemeMode.neon:
        currentTheme = TapZenThemes.neonTheme(false);
        break;
      case AppThemeMode.wood:
        currentTheme = TapZenThemes.woodTheme(false);
        break;
    }

    return MaterialApp(
      title: 'TapZen',
      debugShowCheckedModeBanner: false,
      theme: currentTheme,
      home: HomeScreen(onThemeChanged: _changeTheme),
      routes: {
        '/spinner': (context) => SpinnerScreen(onThemeChanged: _changeTheme),
        '/cube': (context) => CubeScreen(onThemeChanged: _changeTheme),
        '/bubbles': (context) => BubblePopScreen(onThemeChanged: _changeTheme),
        '/settings': (context) => SettingsScreen(
          onThemeChanged: _changeTheme,
          currentTheme: _currentTheme,
        ),
      },
    );
  }
}

// Placeholder for legacy game screen
class LegacyGameScreen extends StatelessWidget {
  const LegacyGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Game')),
      body: const Center(
        child: Text('Legacy Game Screen'),
      ),
    );
  }
}
