import '../../domain/entities/cube_state.dart';

class CubeSideModel extends CubeSide {
  const CubeSideModel({
    required super.id,
    required super.action,
    required super.toggleState,
    required super.interactionCount,
  });

  factory CubeSideModel.fromJson(Map<String, dynamic> json) {
    return CubeSideModel(
      id: json['id'] as int,
      action: json['action'] as String,
      toggleState: json['toggleState'] as bool,
      interactionCount: json['interactionCount'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'action': action,
      'toggleState': toggleState,
      'interactionCount': interactionCount,
    };
  }

  factory CubeSideModel.fromEntity(CubeSide entity) {
    return CubeSideModel(
      id: entity.id,
      action: entity.action,
      toggleState: entity.toggleState,
      interactionCount: entity.interactionCount,
    );
  }
}

class CubeStateModel extends CubeState {
  const CubeStateModel({
    required super.sides,
    required super.activeSide,
    required super.totalInteractions,
  });

  factory CubeStateModel.fromJson(Map<String, dynamic> json) {
    final sides = (json['sides'] as List)
        .map((s) => CubeSideModel.fromJson(s as Map<String, dynamic>))
        .toList();
    return CubeStateModel(
      sides: sides,
      activeSide: json['activeSide'] as int,
      totalInteractions: json['totalInteractions'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sides': sides.map((s) => (s as CubeSideModel).toJson()).toList(),
      'activeSide': activeSide,
      'totalInteractions': totalInteractions,
    };
  }

  factory CubeStateModel.fromEntity(CubeState entity) {
    return CubeStateModel(
      sides: entity.sides
          .map((s) => CubeSideModel.fromEntity(s))
          .toList(),
      activeSide: entity.activeSide,
      totalInteractions: entity.totalInteractions,
    );
  }
}
