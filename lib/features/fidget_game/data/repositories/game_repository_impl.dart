import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/stress_state.dart';
import '../../domain/entities/spinner_state.dart';
import '../../domain/entities/bubble_pop_state.dart';
import '../../domain/entities/cube_state.dart';
import '../../domain/repositories/stress_repository.dart';
import '../../domain/repositories/spinner_repository.dart';
import '../../domain/repositories/bubble_pop_repository.dart';
import '../../domain/repositories/cube_repository.dart';
import '../datasources/game_local_data_source.dart';
import '../models/stress_state_model.dart';
import '../models/spinner_state_model.dart';
import '../models/bubble_pop_state_model.dart';
import '../models/cube_state_model.dart';

class StressRepositoryImpl implements StressRepository {
  final GameLocalDataSource localDataSource;

  StressRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, StressState>> getStressState() async {
    try {
      final state = await localDataSource.getStressState();
      return Right(state);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, StressState>> decreaseStress(int amount) async {
    try {
      final currentState = await localDataSource.getStressState();
      final newLevel = (currentState.stressLevel - amount).clamp(0, 100);
      final newState = StressStateModel(
        stressLevel: newLevel,
        totalPlayTime: currentState.totalPlayTime,
        lastPlayTime: DateTime.now(),
      );
      final savedState = await localDataSource.saveStressState(newState);
      return Right(savedState);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, StressState>> resetStress() async {
    try {
      final newState = StressStateModel(
        stressLevel: 50,
        totalPlayTime: 0,
        lastPlayTime: DateTime.now(),
      );
      final savedState = await localDataSource.saveStressState(newState);
      return Right(savedState);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, StressState>> updatePlayTime(int seconds) async {
    try {
      final currentState = await localDataSource.getStressState();
      final newState = StressStateModel(
        stressLevel: currentState.stressLevel,
        totalPlayTime: currentState.totalPlayTime + seconds,
        lastPlayTime: DateTime.now(),
      );
      final savedState = await localDataSource.saveStressState(newState);
      return Right(savedState);
    } catch (e) {
      return Left(CacheFailure());
    }
  }
}

class SpinnerRepositoryImpl implements SpinnerRepository {
  final GameLocalDataSource localDataSource;

  SpinnerRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, SpinnerState>> getSpinnerState() async {
    try {
      final state = await localDataSource.getSpinnerState();
      return Right(state);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, SpinnerState>> spin(double velocity) async {
    try {
      final currentState = await localDataSource.getSpinnerState();
      final newState = SpinnerStateModel(
        rotationAngle: currentState.rotationAngle,
        velocity: velocity,
        spinCount: currentState.spinCount + 1,
        isSpinning: true,
      );
      final savedState = await localDataSource.saveSpinnerState(newState);
      return Right(savedState);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, SpinnerState>> updateRotation(double angle) async {
    try {
      final currentState = await localDataSource.getSpinnerState();
      final newState = SpinnerStateModel(
        rotationAngle: angle % 360,
        velocity: currentState.velocity,
        spinCount: currentState.spinCount,
        isSpinning: currentState.velocity > 0,
      );
      final savedState = await localDataSource.saveSpinnerState(newState);
      return Right(savedState);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, SpinnerState>> resetSpinner() async {
    try {
      final newState = const SpinnerStateModel(
        rotationAngle: 0,
        velocity: 0,
        spinCount: 0,
        isSpinning: false,
      );
      final savedState = await localDataSource.saveSpinnerState(newState);
      return Right(savedState);
    } catch (e) {
      return Left(CacheFailure());
    }
  }
}

class BubblePopRepositoryImpl implements BubblePopRepository {
  final GameLocalDataSource localDataSource;

  BubblePopRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, BubblePopState>> getBubblePopState() async {
    try {
      final state = await localDataSource.getBubblePopState();
      return Right(state);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, BubblePopState>> popBubble(String bubbleId) async {
    try {
      final currentState = await localDataSource.getBubblePopState();
      final updatedBubbles = currentState.bubbles.map((b) {
        if (b.id == bubbleId && !b.isPopped) {
          return b.copyWith(isPopped: true);
        }
        return b;
      }).toList();

      final poppedCount = updatedBubbles.where((b) => b.isPopped).length;
      final newState = BubblePopStateModel(
        bubbles: updatedBubbles,
        poppedCount: poppedCount,
        score: poppedCount * 10,
      );
      final savedState = await localDataSource.saveBubblePopState(newState);
      return Right(savedState);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, BubblePopState>> resetBubbles() async {
    try {
      final newState = BubblePopStateModel(
        bubbles: List.generate(
          12,
          (index) => BubbleModel(id: 'bubble_$index', isPopped: false),
        ),
        poppedCount: 0,
        score: 0,
      );
      final savedState = await localDataSource.saveBubblePopState(newState);
      return Right(savedState);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, BubblePopState>> generateNewBubbles() async {
    try {
      final currentState = await localDataSource.getBubblePopState();
      final newState = BubblePopStateModel(
        bubbles: List.generate(
          12,
          (index) => BubbleModel(id: 'bubble_${DateTime.now().millisecondsSinceEpoch}_$index', isPopped: false),
        ),
        poppedCount: 0,
        score: currentState.score,
      );
      final savedState = await localDataSource.saveBubblePopState(newState);
      return Right(savedState);
    } catch (e) {
      return Left(CacheFailure());
    }
  }
}

class CubeRepositoryImpl implements CubeRepository {
  final GameLocalDataSource localDataSource;

  CubeRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, CubeState>> getCubeState() async {
    try {
      final state = await localDataSource.getCubeState();
      return Right(state);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, CubeState>> interactWithSide(int sideId) async {
    try {
      final currentState = await localDataSource.getCubeState();
      final updatedSides = currentState.sides.map((side) {
        if (side.id == sideId) {
          return side.copyWith(interactionCount: side.interactionCount + 1);
        }
        return side;
      }).toList();

      final newState = CubeStateModel(
        sides: updatedSides,
        activeSide: sideId,
        totalInteractions: currentState.totalInteractions + 1,
      );
      final savedState = await localDataSource.saveCubeState(newState);
      return Right(savedState);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, CubeState>> toggleSide(int sideId) async {
    try {
      final currentState = await localDataSource.getCubeState();
      final updatedSides = currentState.sides.map((side) {
        if (side.id == sideId && side.action == 'toggle') {
          return side.copyWith(
            toggleState: !side.toggleState,
            interactionCount: side.interactionCount + 1,
          );
        }
        return side;
      }).toList();

      final newState = CubeStateModel(
        sides: updatedSides,
        activeSide: sideId,
        totalInteractions: currentState.totalInteractions + 1,
      );
      final savedState = await localDataSource.saveCubeState(newState);
      return Right(savedState);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, CubeState>> rotateCube(int sideId) async {
    try {
      final currentState = await localDataSource.getCubeState();
      final updatedSides = currentState.sides.map((side) {
        if (side.id == sideId) {
          return side.copyWith(interactionCount: side.interactionCount + 1);
        }
        return side;
      }).toList();

      final newState = CubeStateModel(
        sides: updatedSides,
        activeSide: sideId,
        totalInteractions: currentState.totalInteractions + 1,
      );
      final savedState = await localDataSource.saveCubeState(newState);
      return Right(savedState);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, CubeState>> resetCube() async {
    try {
      final newState = const CubeStateModel(
        sides: [
          CubeSideModel(
            id: 1,
            action: 'tap',
            toggleState: false,
            interactionCount: 0,
          ),
          CubeSideModel(
            id: 2,
            action: 'toggle',
            toggleState: false,
            interactionCount: 0,
          ),
          CubeSideModel(
            id: 3,
            action: 'tap',
            toggleState: false,
            interactionCount: 0,
          ),
          CubeSideModel(
            id: 4,
            action: 'slide',
            toggleState: false,
            interactionCount: 0,
          ),
          CubeSideModel(
            id: 5,
            action: 'toggle',
            toggleState: false,
            interactionCount: 0,
          ),
          CubeSideModel(
            id: 6,
            action: 'tap',
            toggleState: false,
            interactionCount: 0,
          ),
        ],
        activeSide: 1,
        totalInteractions: 0,
      );
      final savedState = await localDataSource.saveCubeState(newState);
      return Right(savedState);
    } catch (e) {
      return Left(CacheFailure());
    }
  }
}
