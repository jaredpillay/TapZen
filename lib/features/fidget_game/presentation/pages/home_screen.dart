import 'package:flutter/material.dart';
import '../../../core/theme/theme_manager.dart';
import '../widgets/game_mode_card.dart';

class HomeScreen extends StatelessWidget {
  final Function(AppThemeMode) onThemeChanged;

  const HomeScreen({
    super.key,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TapZen'),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Header
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text(
                        'Welcome to TapZen 🎮',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Take a break and reduce your stress with interactive fidget toys',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              Text(
                'Choose Your Fidget Toy',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),

              // Game Mode Cards
              GameModeCard(
                title: 'Fidget Spinner',
                description: 'Swipe to spin with glowing trails',
                icon: Icons.radio_button_checked,
                color: Colors.blue,
                onTap: () {
                  Navigator.pushNamed(context, '/spinner');
                },
              ),
              const SizedBox(height: 16),

              GameModeCard(
                title: 'Fidget Cube',
                description: 'Tap, toggle, and slide each side',
                icon: Icons.category,
                color: Colors.purple,
                onTap: () {
                  Navigator.pushNamed(context, '/cube');
                },
              ),
              const SizedBox(height: 16),

              GameModeCard(
                title: 'Bubble Pop',
                description: 'Tap bubbles with sound & vibration',
                icon: Icons.bubble_chart,
                color: Colors.orange,
                onTap: () {
                  Navigator.pushNamed(context, '/bubbles');
                },
              ),
              const SizedBox(height: 32),

              // Features Info
              Text(
                'Key Features',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),

              FeatureItem(
                icon: Icons.show_chart,
                title: 'Stress Meter',
                description: 'Track your stress level as you play',
              ),
              const SizedBox(height: 12),

              FeatureItem(
                icon: Icons.vibration,
                title: 'Haptic Feedback',
                description: 'Feel every interaction with vibration',
              ),
              const SizedBox(height: 12),

              FeatureItem(
                icon: Icons.volume_up,
                title: 'Sound Effects',
                description: 'Satisfying audio for each interaction',
              ),
              const SizedBox(height: 12),

              FeatureItem(
                icon: Icons.notifications,
                title: 'Break Reminders',
                description: 'Get hourly reminders to take breaks',
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const FeatureItem({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
