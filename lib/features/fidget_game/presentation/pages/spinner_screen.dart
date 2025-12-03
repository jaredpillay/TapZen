import 'package:flutter/material.dart';
import '../../../core/theme/theme_manager.dart';
import '../widgets/fidget_spinner.dart';
import '../widgets/stress_meter.dart';

class SpinnerScreen extends StatefulWidget {
  final Function(AppThemeMode) onThemeChanged;

  const SpinnerScreen({
    super.key,
    required this.onThemeChanged,
  });

  @override
  State<SpinnerScreen> createState() => _SpinnerScreenState();
}

class _SpinnerScreenState extends State<SpinnerScreen> {
  int spinCount = 0;
  int stressLevel = 50;

  void _onSpun() {
    setState(() {
      spinCount++;
      // Decrease stress by 5 for each spin (minimum 0)
      stressLevel = (stressLevel - 5).clamp(0, 100);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fidget Spinner'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Stress Meter
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: StressMeterWidget(
                stressLevel: stressLevel,
              ),
            ),

            // Spinner Widget
            SizedBox(
              height: 400,
              child: Center(
                child: FidgetSpinner(
                  primaryColor: colorScheme.primary,
                  secondaryColor: colorScheme.secondary,
                  onSpun: _onSpun,
                ),
              ),
            ),

            // Stats Card
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Text(
                                'Total Spins',
                                style: theme.textTheme.labelLarge,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '$spinCount',
                                style: theme.textTheme.headlineSmall?.copyWith(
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
                                style: theme.textTheme.labelLarge,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '$stressLevel%',
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  color: colorScheme.secondary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Instructions
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                color: colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      Text(
                        '💡 Tip',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Swipe across the spinner to make it spin! The faster you swipe, the faster it spins.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
