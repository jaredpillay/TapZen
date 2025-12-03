import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/usecase.dart';
import '../../domain/entities/spinner_state.dart';
import '../../domain/repositories/spinner_repository.dart';

class SpinSpinner implements UseCase<SpinnerState, double> {
  final SpinnerRepository repository;

  SpinSpinner(this.repository);

  @override
  Future<Either<Failure, SpinnerState>> call(double velocity) async {
    return await repository.spin(velocity);
  }
}

class UpdateSpinnerRotation implements UseCase<SpinnerState, double> {
  final SpinnerRepository repository;

  UpdateSpinnerRotation(this.repository);

  @override
  Future<Either<Failure, SpinnerState>> call(double angle) async {
    return await repository.updateRotation(angle);
  }
}

class ResetSpinner implements UseCase<SpinnerState, NoParams> {
  final SpinnerRepository repository;

  ResetSpinner(this.repository);

  @override
  Future<Either<Failure, SpinnerState>> call(NoParams params) async {
    return await repository.resetSpinner();
  }
}

class GetSpinnerState implements UseCase<SpinnerState, NoParams> {
  final SpinnerRepository repository;

  GetSpinnerState(this.repository);

  @override
  Future<Either<Failure, SpinnerState>> call(NoParams params) async {
    return await repository.getSpinnerState();
  }
}
