part of 'game_bloc.dart';

abstract class StressEvent extends Equatable {
  const StressEvent();

  @override
  List<Object> get props => [];
}

class GetStressEvent extends StressEvent {}

class PlayGameEvent extends StressEvent {}

class ResetStressEvent extends StressEvent {}
