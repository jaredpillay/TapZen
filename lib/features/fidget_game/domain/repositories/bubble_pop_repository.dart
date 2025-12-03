import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/bubble_pop_state.dart';

abstract class BubblePopRepository {
  Future<Either<Failure, BubblePopState>> getBubblePopState();
  Future<Either<Failure, BubblePopState>> popBubble(String bubbleId);
  Future<Either<Failure, BubblePopState>> resetBubbles();
  Future<Either<Failure, BubblePopState>> generateNewBubbles();
}
