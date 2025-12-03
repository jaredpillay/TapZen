import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/spinner_state.dart';

abstract class SpinnerRepository {
  Future<Either<Failure, SpinnerState>> getSpinnerState();
  Future<Either<Failure, SpinnerState>> spin(double velocity);
  Future<Either<Failure, SpinnerState>> updateRotation(double angle);
  Future<Either<Failure, SpinnerState>> resetSpinner();
}
