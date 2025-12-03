import 'package:equatable/equatable.dart';

// Stress level ranges from 0 (relaxed) to 100 (stressed)
class StressState extends Equatable {
  final int stressLevel; // 0-100
  final int totalPlayTime; // in seconds
  final DateTime lastPlayTime;

  const StressState({
    required this.stressLevel,
    required this.totalPlayTime,
    required this.lastPlayTime,
  });

  factory StressState.initial() {
    return StressState(
      stressLevel: 50,
      totalPlayTime: 0,
      lastPlayTime: DateTime.now(),
    );
  }

  StressState copyWith({
    int? stressLevel,
    int? totalPlayTime,
    DateTime? lastPlayTime,
  }) {
    return StressState(
      stressLevel: stressLevel ?? this.stressLevel,
      totalPlayTime: totalPlayTime ?? this.totalPlayTime,
      lastPlayTime: lastPlayTime ?? this.lastPlayTime,
    );
  }

  String get stressCategory {
    if (stressLevel < 25) return 'Relaxed 😌';
    if (stressLevel < 50) return 'Calm 🙂';
    if (stressLevel < 75) return 'Stressed 😟';
    return 'Very Stressed 😰';
  }

  @override
  List<Object?> get props => [stressLevel, totalPlayTime, lastPlayTime];
}
