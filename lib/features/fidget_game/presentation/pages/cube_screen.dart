import 'package:flutter/material.dart';
import '../../../core/theme/theme_manager.dart';
import '../widgets/fidget_cube.dart';
import '../widgets/stress_meter.dart';

class CubeScreen extends StatefulWidget {
  final Function(AppThemeMode) onThemeChanged;

  const CubeScreen({
    super.key,
    required this.onThemeChanged,
  });

  @override
  State<CubeScreen> createState() => _CubeScreenState();
}

class _CubeScreenState extends State<CubeScreen> {
  int stressLevel = 50;
  int totalInteractionsAllTime = 0;

  void _onInteract() {
    setState(() {
      totalInteractionsAllTime++;
      // Decrease stress by 2 for each interaction
      stressLevel = (stressLevel - 2).clamp(0, 100);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fidget Cube'),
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
                          'Total Interactions',
                          style: theme.textTheme.labelSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$totalInteractionsAllTime',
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

          // Fidget Cube
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: FidgetCube(
                primaryColor: colorScheme.primary,
                secondaryColor: colorScheme.secondary,
                onInteract: _onInteract,
              ),
            ),
          ),

          // Tips
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              color: colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    Text(
                      '💡 Tap each side to interact',
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Toggle sides switch states, tap sides register a click',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
