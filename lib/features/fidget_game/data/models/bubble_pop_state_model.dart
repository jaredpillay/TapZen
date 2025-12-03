import '../../domain/entities/bubble_pop_state.dart';

class BubbleModel extends Bubble {
  const BubbleModel({
    required super.id,
    required super.isPopped,
  });

  factory BubbleModel.fromJson(Map<String, dynamic> json) {
    return BubbleModel(
      id: json['id'] as String,
      isPopped: json['isPopped'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'isPopped': isPopped,
    };
  }

  factory BubbleModel.fromEntity(Bubble entity) {
    return BubbleModel(
      id: entity.id,
      isPopped: entity.isPopped,
    );
  }
}

class BubblePopStateModel extends BubblePopState {
  const BubblePopStateModel({
    required super.bubbles,
    required super.poppedCount,
    required super.score,
  });

  factory BubblePopStateModel.fromJson(Map<String, dynamic> json) {
    final bubbles = (json['bubbles'] as List)
        .map((b) => BubbleModel.fromJson(b as Map<String, dynamic>))
        .toList();
    return BubblePopStateModel(
      bubbles: bubbles,
      poppedCount: json['poppedCount'] as int,
      score: json['score'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bubbles': bubbles.map((b) => (b as BubbleModel).toJson()).toList(),
      'poppedCount': poppedCount,
      'score': score,
    };
  }

  factory BubblePopStateModel.fromEntity(BubblePopState entity) {
    return BubblePopStateModel(
      bubbles: entity.bubbles
          .map((b) => BubbleModel.fromEntity(b))
          .toList(),
      poppedCount: entity.poppedCount,
      score: entity.score,
    );
  }
}
