import 'package:equatable/equatable.dart';

class CubeSide extends Equatable {
  final int id; // 1-6 for each side
  final String action; // tap, toggle, slide, etc.
  final bool toggleState;
  final int interactionCount;

  const CubeSide({
    required this.id,
    required this.action,
    required this.toggleState,
    required this.interactionCount,
  });

  CubeSide copyWith({
    int? id,
    String? action,
    bool? toggleState,
    int? interactionCount,
  }) {
    return CubeSide(
      id: id ?? this.id,
      action: action ?? this.action,
      toggleState: toggleState ?? this.toggleState,
      interactionCount: interactionCount ?? this.interactionCount,
    );
  }

  @override
  List<Object?> get props => [id, action, toggleState, interactionCount];
}

class CubeState extends Equatable {
  final List<CubeSide> sides;
  final int activeSide; // 1-6
  final int totalInteractions;

  const CubeState({
    required this.sides,
    required this.activeSide,
    required this.totalInteractions,
  });

  factory CubeState.initial() {
    return CubeState(
      sides: [
        const CubeSide(
          id: 1,
          action: 'tap',
          toggleState: false,
          interactionCount: 0,
        ),
        const CubeSide(
          id: 2,
          action: 'toggle',
          toggleState: false,
          interactionCount: 0,
        ),
        const CubeSide(
          id: 3,
          action: 'tap',
          toggleState: false,
          interactionCount: 0,
        ),
        const CubeSide(
          id: 4,
          action: 'slide',
          toggleState: false,
          interactionCount: 0,
        ),
        const CubeSide(
          id: 5,
          action: 'toggle',
          toggleState: false,
          interactionCount: 0,
        ),
        const CubeSide(
          id: 6,
          action: 'tap',
          toggleState: false,
          interactionCount: 0,
        ),
      ],
      activeSide: 1,
      totalInteractions: 0,
    );
  }

  CubeState copyWith({
    List<CubeSide>? sides,
    int? activeSide,
    int? totalInteractions,
  }) {
    return CubeState(
      sides: sides ?? this.sides,
      activeSide: activeSide ?? this.activeSide,
      totalInteractions: totalInteractions ?? this.totalInteractions,
    );
  }

  @override
  List<Object?> get props => [sides, activeSide, totalInteractions];
}
