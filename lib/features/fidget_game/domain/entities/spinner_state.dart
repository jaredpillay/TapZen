import 'package:equatable/equatable.dart';

class SpinnerState extends Equatable {
  final double rotationAngle; // 0-360 degrees
  final double velocity; // spin speed
  final int spinCount;
  final bool isSpinning;

  const SpinnerState({
    required this.rotationAngle,
    required this.velocity,
    required this.spinCount,
    required this.isSpinning,
  });

  factory SpinnerState.initial() {
    return const SpinnerState(
      rotationAngle: 0,
      velocity: 0,
      spinCount: 0,
      isSpinning: false,
    );
  }

  SpinnerState copyWith({
    double? rotationAngle,
    double? velocity,
    int? spinCount,
    bool? isSpinning,
  }) {
    return SpinnerState(
      rotationAngle: rotationAngle ?? this.rotationAngle,
      velocity: velocity ?? this.velocity,
      spinCount: spinCount ?? this.spinCount,
      isSpinning: isSpinning ?? this.isSpinning,
    );
  }

  @override
  List<Object?> get props => [rotationAngle, velocity, spinCount, isSpinning];
}
