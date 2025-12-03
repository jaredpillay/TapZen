import '../../domain/entities/spinner_state.dart';

class SpinnerStateModel extends SpinnerState {
  const SpinnerStateModel({
    required super.rotationAngle,
    required super.velocity,
    required super.spinCount,
    required super.isSpinning,
  });

  factory SpinnerStateModel.fromJson(Map<String, dynamic> json) {
    return SpinnerStateModel(
      rotationAngle: (json['rotationAngle'] as num).toDouble(),
      velocity: (json['velocity'] as num).toDouble(),
      spinCount: json['spinCount'] as int,
      isSpinning: json['isSpinning'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'rotationAngle': rotationAngle,
      'velocity': velocity,
      'spinCount': spinCount,
      'isSpinning': isSpinning,
    };
  }

  factory SpinnerStateModel.fromEntity(SpinnerState entity) {
    return SpinnerStateModel(
      rotationAngle: entity.rotationAngle,
      velocity: entity.velocity,
      spinCount: entity.spinCount,
      isSpinning: entity.isSpinning,
    );
  }
}
