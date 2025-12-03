part of 'bubble_pop_bloc.dart';

abstract class BubblePopBlocState extends Equatable {
  const BubblePopBlocState();

  @override
  List<Object> get props => [];
}

class BubblePopInitial extends BubblePopBlocState {}

class BubblePopLoaded extends BubblePopBlocState {
  final BubblePopState bubblePopState;

  const BubblePopLoaded(this.bubblePopState);

  @override
  List<Object> get props => [bubblePopState];
}

class BubblePopError extends BubblePopBlocState {
  final String message;

  const BubblePopError(this.message);

  @override
  List<Object> get props => [message];
}
