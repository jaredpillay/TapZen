import '../../domain/entities/stress_state.dart';

class StressStateModel extends StressState {
  const StressStateModel({
    required super.stressLevel,
    required super.totalPlayTime,
    required super.lastPlayTime,
  });

  factory StressStateModel.fromJson(Map<String, dynamic> json) {
    return StressStateModel(
      stressLevel: json['stressLevel'] as int,
      totalPlayTime: json['totalPlayTime'] as int,
      lastPlayTime: DateTime.parse(json['lastPlayTime'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'stressLevel': stressLevel,
      'totalPlayTime': totalPlayTime,
      'lastPlayTime': lastPlayTime.toIso8601String(),
    };
  }

  factory StressStateModel.fromEntity(StressState entity) {
    return StressStateModel(
      stressLevel: entity.stressLevel,
      totalPlayTime: entity.totalPlayTime,
      lastPlayTime: entity.lastPlayTime,
    );
  }
}
