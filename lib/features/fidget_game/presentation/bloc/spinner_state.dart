part of 'spinner_bloc.dart';

abstract class SpinnerBlocState extends Equatable {
  const SpinnerBlocState();

  @override
  List<Object> get props => [];
}

class SpinnerInitial extends SpinnerBlocState {}

class SpinnerLoaded extends SpinnerBlocState {
  final SpinnerState spinnerState;

  const SpinnerLoaded(this.spinnerState);

  @override
  List<Object> get props => [spinnerState];
}

class SpinnerError extends SpinnerBlocState {
  final String message;

  const SpinnerError(this.message);

  @override
  List<Object> get props => [message];
}
