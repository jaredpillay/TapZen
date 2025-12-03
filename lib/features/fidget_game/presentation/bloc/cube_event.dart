part of 'cube_bloc.dart';

abstract class CubeEvent extends Equatable {
  const CubeEvent();

  @override
  List<Object> get props => [];
}

class InteractWithSideEvent extends CubeEvent {
  final int sideId;

  const InteractWithSideEvent(this.sideId);

  @override
  List<Object> get props => [sideId];
}

class ToggleSideEvent extends CubeEvent {
  final int sideId;

  const ToggleSideEvent(this.sideId);

  @override
  List<Object> get props => [sideId];
}

class RotateCubeEvent extends CubeEvent {
  final int sideId;

  const RotateCubeEvent(this.sideId);

  @override
  List<Object> get props => [sideId];
}

class ResetCubeEvent extends CubeEvent {}

class GetCubeStateEvent extends CubeEvent {}
