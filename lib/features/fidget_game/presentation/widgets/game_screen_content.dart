import 'package:flutter/material.dart';
import 'tap_button.dart';
import 'score_display.dart';

class GameScreenContent extends StatelessWidget {
  const GameScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TapZen'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScoreDisplay(
                tapCount: 0,
                highScore: 0,
              ),
              const SizedBox(height: 48),
              TapButton(
                onTap: () {
                  // Handle tap
                },
              ),
              const SizedBox(height: 20),
              Text(
                'Tap the button to play!',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
