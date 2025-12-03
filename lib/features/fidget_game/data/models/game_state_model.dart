import '../../domain/entities/game_state.dart';

class GameStateModel extends GameState {
  const GameStateModel({
    required super.tapCount,
    required super.highScore,
    required super.lastTapTime,
  });

  factory GameStateModel.fromJson(Map<String, dynamic> json) {
    return GameStateModel(
      tapCount: json['tapCount'] as int,
      highScore: json['highScore'] as int,
      lastTapTime: DateTime.parse(json['lastTapTime'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tapCount': tapCount,
      'highScore': highScore,
      'lastTapTime': lastTapTime.toIso8601String(),
    };
  }

  factory GameStateModel.fromEntity(GameState entity) {
    return GameStateModel(
      tapCount: entity.tapCount,
      highScore: entity.highScore,
      lastTapTime: entity.lastTapTime,
    );
  }
}
