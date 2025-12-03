import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/theme/theme_manager.dart';
import '../../core/services/notification_service.dart';
import '../../core/services/game_feedback_service.dart';

class SettingsScreen extends StatefulWidget {
  final Function(AppThemeMode) onThemeChanged;
  final AppThemeMode currentTheme;

  const SettingsScreen({
    super.key,
    required this.onThemeChanged,
    required this.currentTheme,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late double hapticIntensity;
  late bool breakRemindersEnabled;
  late bool soundEnabled;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      hapticIntensity = prefs.getDouble('haptic_intensity') ?? 1.0;
      soundEnabled = prefs.getBool('sound_enabled') ?? true;
    });
    breakRemindersEnabled =
        await NotificationService.isBreakRemindersEnabled();
    setState(() {});
  }

  Future<void> _saveHapticIntensity(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('haptic_intensity', value);
    setState(() => hapticIntensity = value);
    GameFeedbackService.onStressDecrease();
  }

  Future<void> _saveSoundEnabled(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('sound_enabled', value);
    setState(() => soundEnabled = value);
  }

  Future<void> _saveBreakReminders(bool value) async {
    await NotificationService.setBreakRemindersEnabled(value);
    setState(() => breakRemindersEnabled = value);
    if (value) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Break reminders enabled')),
      );
    }
  }

  void _saveTheme(AppThemeMode theme) {
    widget.onThemeChanged(theme);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Theme changed to ${theme.name}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 0,
      ),
      body: ListView(
        children: [
          // Theme Settings
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Theme',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                GridView.count(
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    ThemeCard(
                      name: 'Pastel',
                      isSelected: widget.currentTheme == AppThemeMode.pastel,
                      onTap: () => _saveTheme(AppThemeMode.pastel),
                      gradientColors: const [
                        Color(0xFFB8E6F5),
                        Color(0xFFFFC7E1),
                        Color(0xFFD5F4E6),
                      ],
                    ),
                    ThemeCard(
                      name: 'Neon',
                      isSelected: widget.currentTheme == AppThemeMode.neon,
                      onTap: () => _saveTheme(AppThemeMode.neon),
                      gradientColors: const [
                        Color(0xFF00FF88),
                        Color(0xFFFF006E),
                        Color(0xFF00D9FF),
                      ],
                    ),
                    ThemeCard(
                      name: 'Wood',
                      isSelected: widget.currentTheme == AppThemeMode.wood,
                      onTap: () => _saveTheme(AppThemeMode.wood),
                      gradientColors: const [
                        Color(0xFFA0522D),
                        Color(0xF5DEB3),
                        Color(0xFF8B4513),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(),

          // Haptics Settings
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Haptics',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.vibration),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Haptic Intensity',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          Text(
                            '${(hapticIntensity * 100).toStringAsFixed(0)}%',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Slider(
                  value: hapticIntensity,
                  onChanged: _saveHapticIntensity,
                  min: 0,
                  max: 1,
                  divisions: 10,
                ),
              ],
            ),
          ),
          const Divider(),

          // Sound Settings
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Row(
              children: [
                const Icon(Icons.volume_up),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    'Sound Effects',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                Switch(
                  value: soundEnabled,
                  onChanged: _saveSoundEnabled,
                ),
              ],
            ),
          ),
          const Divider(),

          // Notification Settings
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Row(
              children: [
                const Icon(Icons.notifications),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Break Reminders',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      Text(
                        'Get hourly reminders to take a fidget break',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: breakRemindersEnabled,
                  onChanged: _saveBreakReminders,
                ),
              ],
            ),
          ),
          const Divider(),

          // About Section
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'About',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ListTile(
                  title: const Text('Version'),
                  subtitle: const Text('1.0.0'),
                ),
                ListTile(
                  title: const Text('App'),
                  subtitle: const Text('TapZen - Digital Fidget Simulator'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ThemeCard extends StatelessWidget {
  final String name;
  final bool isSelected;
  final VoidCallback onTap;
  final List<Color> gradientColors;

  const ThemeCard({
    super.key,
    required this.name,
    required this.isSelected,
    required this.onTap,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isSelected ? Colors.blue : Colors.transparent,
            width: 3,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isSelected)
                const Icon(
                  Icons.check_circle,
                  color: Colors.white,
                  size: 32,
                ),
              const SizedBox(height: 8),
              Text(
                name,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
