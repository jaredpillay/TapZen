import 'package:equatable/equatable.dart';

class Bubble extends Equatable {
  final String id;
  final bool isPopped;

  const Bubble({
    required this.id,
    required this.isPopped,
  });

  Bubble copyWith({bool? isPopped}) {
    return Bubble(
      id: id,
      isPopped: isPopped ?? this.isPopped,
    );
  }

  @override
  List<Object?> get props => [id, isPopped];
}

class BubblePopState extends Equatable {
  final List<Bubble> bubbles;
  final int poppedCount;
  final int score;

  const BubblePopState({
    required this.bubbles,
    required this.poppedCount,
    required this.score,
  });

  factory BubblePopState.initial() {
    final initialBubbles = List.generate(
      12,
      (index) => Bubble(id: 'bubble_$index', isPopped: false),
    );
    return BubblePopState(
      bubbles: initialBubbles,
      poppedCount: 0,
      score: 0,
    );
  }

  BubblePopState copyWith({
    List<Bubble>? bubbles,
    int? poppedCount,
    int? score,
  }) {
    return BubblePopState(
      bubbles: bubbles ?? this.bubbles,
      poppedCount: poppedCount ?? this.poppedCount,
      score: score ?? this.score,
    );
  }

  @override
  List<Object?> get props => [bubbles, poppedCount, score];
}
