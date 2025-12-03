import 'package:equatable/equatable.dart';

class GameState extends Equatable {
  final int tapCount;
  final int highScore;
  final DateTime lastTapTime;

  const GameState({
    required this.tapCount,
    required this.highScore,
    required this.lastTapTime,
  });

  factory GameState.initial() {
    return GameState(
      tapCount: 0,
      highScore: 0,
      lastTapTime: DateTime.now(),
    );
  }

  GameState copyWith({
    int? tapCount,
    int? highScore,
    DateTime? lastTapTime,
  }) {
    return GameState(
      tapCount: tapCount ?? this.tapCount,
      highScore: highScore ?? this.highScore,
      lastTapTime: lastTapTime ?? this.lastTapTime,
    );
  }

  @override
  List<Object?> get props => [tapCount, highScore, lastTapTime];
}
