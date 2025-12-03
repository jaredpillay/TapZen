import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/usecase.dart';
import '../entities/game_state.dart';
import '../repositories/game_repository.dart';

class IncrementTapCount implements UseCase<GameState, NoParams> {
  final GameRepository repository;

  IncrementTapCount(this.repository);

  @override
  Future<Either<Failure, GameState>> call(NoParams params) async {
    return await repository.incrementTapCount();
  }
}
