import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/game_state.dart';

abstract class GameRepository {
  Future<Either<Failure, GameState>> getCurrentGameState();
  Future<Either<Failure, GameState>> incrementTapCount();
  Future<Either<Failure, GameState>> resetGame();
  Future<Either<Failure, int>> getHighScore();
}
