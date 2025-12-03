part of 'bubble_pop_bloc.dart';

abstract class BubblePopEvent extends Equatable {
  const BubblePopEvent();

  @override
  List<Object> get props => [];
}

class PopBubbleEvent extends BubblePopEvent {
  final String bubbleId;

  const PopBubbleEvent(this.bubbleId);

  @override
  List<Object> get props => [bubbleId];
}

class ResetBubblesEvent extends BubblePopEvent {}

class GenerateNewBubblesEvent extends BubblePopEvent {}

class GetBubblePopStateEvent extends BubblePopEvent {}
