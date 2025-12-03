import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/cube_state.dart';

abstract class CubeRepository {
  Future<Either<Failure, CubeState>> getCubeState();
  Future<Either<Failure, CubeState>> interactWithSide(int sideId);
  Future<Either<Failure, CubeState>> toggleSide(int sideId);
  Future<Either<Failure, CubeState>> rotateCube(int sideId);
  Future<Either<Failure, CubeState>> resetCube();
}
