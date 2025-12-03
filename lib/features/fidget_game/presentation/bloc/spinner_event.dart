part of 'spinner_bloc.dart';

abstract class SpinnerEvent extends Equatable {
  const SpinnerEvent();

  @override
  List<Object> get props => [];
}

class SpinEvent extends SpinnerEvent {
  final double velocity;

  const SpinEvent(this.velocity);

  @override
  List<Object> get props => [velocity];
}

class UpdateRotationEvent extends SpinnerEvent {
  final double angle;

  const UpdateRotationEvent(this.angle);

  @override
  List<Object> get props => [angle];
}

class ResetSpinnerEvent extends SpinnerEvent {}

class GetSpinnerStateEvent extends SpinnerEvent {}
