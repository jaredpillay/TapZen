import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/usecase.dart';
import '../../domain/entities/stress_state.dart';
import '../../domain/repositories/stress_repository.dart';

class DecreaseStress implements UseCase<StressState, int> {
  final StressRepository repository;

  DecreaseStress(this.repository);

  @override
  Future<Either<Failure, StressState>> call(int amount) async {
    return await repository.decreaseStress(amount);
  }
}

class GetStressState implements UseCase<StressState, NoParams> {
  final StressRepository repository;

  GetStressState(this.repository);

  @override
  Future<Either<Failure, StressState>> call(NoParams params) async {
    return await repository.getStressState();
  }
}

class ResetStressState implements UseCase<StressState, NoParams> {
  final StressRepository repository;

  ResetStressState(this.repository);

  @override
  Future<Either<Failure, StressState>> call(NoParams params) async {
    return await repository.resetStress();
  }
}

class UpdatePlayTime implements UseCase<StressState, int> {
  final StressRepository repository;

  UpdatePlayTime(this.repository);

  @override
  Future<Either<Failure, StressState>> call(int seconds) async {
    return await repository.updatePlayTime(seconds);
  }
}
