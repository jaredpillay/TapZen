import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/usecase.dart';
import '../../domain/entities/bubble_pop_state.dart';
import '../../domain/repositories/bubble_pop_repository.dart';

class PopBubble implements UseCase<BubblePopState, String> {
  final BubblePopRepository repository;

  PopBubble(this.repository);

  @override
  Future<Either<Failure, BubblePopState>> call(String bubbleId) async {
    return await repository.popBubble(bubbleId);
  }
}

class ResetBubbles implements UseCase<BubblePopState, NoParams> {
  final BubblePopRepository repository;

  ResetBubbles(this.repository);

  @override
  Future<Either<Failure, BubblePopState>> call(NoParams params) async {
    return await repository.resetBubbles();
  }
}

class GenerateNewBubbles implements UseCase<BubblePopState, NoParams> {
  final BubblePopRepository repository;

  GenerateNewBubbles(this.repository);

  @override
  Future<Either<Failure, BubblePopState>> call(NoParams params) async {
    return await repository.generateNewBubbles();
  }
}

class GetBubblePopState implements UseCase<BubblePopState, NoParams> {
  final BubblePopRepository repository;

  GetBubblePopState(this.repository);

  @override
  Future<Either<Failure, BubblePopState>> call(NoParams params) async {
    return await repository.getBubblePopState();
  }
}
