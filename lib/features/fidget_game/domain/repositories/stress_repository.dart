import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/stress_state.dart';

abstract class StressRepository {
  Future<Either<Failure, StressState>> getStressState();
  Future<Either<Failure, StressState>> decreaseStress(int amount);
  Future<Either<Failure, StressState>> resetStress();
  Future<Either<Failure, StressState>> updatePlayTime(int seconds);
}
