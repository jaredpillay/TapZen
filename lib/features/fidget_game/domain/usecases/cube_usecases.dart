import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/usecase.dart';
import '../../domain/entities/cube_state.dart';
import '../../domain/repositories/cube_repository.dart';

class InteractWithCubeSide implements UseCase<CubeState, int> {
  final CubeRepository repository;

  InteractWithCubeSide(this.repository);

  @override
  Future<Either<Failure, CubeState>> call(int sideId) async {
    return await repository.interactWithSide(sideId);
  }
}

class ToggleCubeSide implements UseCase<CubeState, int> {
  final CubeRepository repository;

  ToggleCubeSide(this.repository);

  @override
  Future<Either<Failure, CubeState>> call(int sideId) async {
    return await repository.toggleSide(sideId);
  }
}

class RotateCube implements UseCase<CubeState, int> {
  final CubeRepository repository;

  RotateCube(this.repository);

  @override
  Future<Either<Failure, CubeState>> call(int sideId) async {
    return await repository.rotateCube(sideId);
  }
}

class ResetCube implements UseCase<CubeState, NoParams> {
  final CubeRepository repository;

  ResetCube(this.repository);

  @override
  Future<Either<Failure, CubeState>> call(NoParams params) async {
    return await repository.resetCube();
  }
}

class GetCubeState implements UseCase<CubeState, NoParams> {
  final CubeRepository repository;

  GetCubeState(this.repository);

  @override
  Future<Either<Failure, CubeState>> call(NoParams params) async {
    return await repository.getCubeState();
  }
}
