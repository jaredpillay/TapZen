part of 'game_bloc.dart';

abstract class StressBlocState extends Equatable {
  const StressBlocState();

  @override
  List<Object> get props => [];
}

class StressInitial extends StressBlocState {}

class StressLoaded extends StressBlocState {
  final StressState stressState;

  const StressLoaded(this.stressState);

  @override
  List<Object> get props => [stressState];
}

class StressError extends StressBlocState {
  final String message;

  const StressError(this.message);

  @override
  List<Object> get props => [message];
}
