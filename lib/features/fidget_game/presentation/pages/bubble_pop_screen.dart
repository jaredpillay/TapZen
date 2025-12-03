import 'package:flutter/material.dart';
import '../../../core/theme/theme_manager.dart';
import '../widgets/bubble_pop_game.dart';
import '../widgets/stress_meter.dart';

class BubblePopScreen extends StatefulWidget {
  final Function(AppThemeMode) onThemeChanged;

  const BubblePopScreen({
    super.key,
    required this.onThemeChanged,
  });

  @override
  State<BubblePopScreen> createState() => _BubblePopScreenState();
}

class _BubblePopScreenState extends State<BubblePopScreen> {
  int stressLevel = 50;
  int totalBubblesPoppedAllTime = 0;

  void _onBubblePop() {
    setState(() {
      totalBubblesPoppedAllTime++;
      // Decrease stress by 3 for each bubble pop
      stressLevel = (stressLevel - 3).clamp(0, 100);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bubble Pop'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Stress Meter
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: StressMeterWidget(
              stressLevel: stressLevel,
            ),
          ),

          // Stats Card
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text(
                          'Total Popped',
                          style: theme.textTheme.labelSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$totalBubblesPoppedAllTime',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          'Stress Level',
                          style: theme.textTheme.labelSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$stressLevel%',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: colorScheme.secondary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Bubble Pop Game
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: BubblePopGame(
                primaryColor: colorScheme.primary,
                secondaryColor: colorScheme.secondary,
                onBubblePop: _onBubblePop,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
