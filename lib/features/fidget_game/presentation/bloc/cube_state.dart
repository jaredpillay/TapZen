part of 'cube_bloc.dart';

abstract class CubeBlocState extends Equatable {
  const CubeBlocState();

  @override
  List<Object> get props => [];
}

class CubeInitial extends CubeBlocState {}

class CubeLoaded extends CubeBlocState {
  final CubeState cubeState;

  const CubeLoaded(this.cubeState);

  @override
  List<Object> get props => [cubeState];
}

class CubeError extends CubeBlocState {
  final String message;

  const CubeError(this.message);

  @override
  List<Object> get props => [message];
}
