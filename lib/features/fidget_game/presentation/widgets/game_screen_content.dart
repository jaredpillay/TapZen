import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/game_bloc.dart';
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
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<GameBloc>().add(ResetEvent());
            },
            tooltip: 'Reset Game',
          ),
        ],
      ),
      body: BlocBuilder<GameBloc, GameBlocState>(
        builder: (context, state) {
          if (state is GameLoaded) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ScoreDisplay(
                      tapCount: state.gameState.tapCount,
                      highScore: state.gameState.highScore,
                    ),
                    const SizedBox(height: 48),
                    TapButton(
                      onTap: () {
                        context.read<GameBloc>().add(TapEvent());
                      },
                    ),
                  ],
                ),
              ),
            );
          } else if (state is GameError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            );
          }
          
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}
