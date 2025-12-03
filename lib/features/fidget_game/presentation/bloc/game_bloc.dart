import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/utils/usecase.dart';
import '../../domain/entities/stress_state.dart';
import '../../domain/usecases/stress_usecases.dart';

part 'game_event.dart';

class StressBloc extends Bloc<StressEvent, StressBlocState> {
  final DecreaseStress decreaseStress;
  final GetStressState getStressState;
  final ResetStressState resetStressState;
  final UpdatePlayTime updatePlayTime;

  StressBloc({
    required this.decreaseStress,
    required this.getStressState,
    required this.resetStressState,
    required this.updatePlayTime,
  }) : super(StressInitial()) {
    on<GetStressEvent>(_onGetStress);
    on<PlayGameEvent>(_onPlayGame);
    on<ResetStressEvent>(_onResetStress);
  }

  Future<void> _onGetStress(
    GetStressEvent event,
    Emitter<StressBlocState> emit,
  ) async {
    final failureOrStress = await getStressState(NoParams());
    
    failureOrStress.fold(
      (failure) => emit(const StressError('Failed to get stress state')),
      (stress) => emit(StressLoaded(stress)),
    );
  }

  Future<void> _onPlayGame(
    PlayGameEvent event,
    Emitter<StressBlocState> emit,
  ) async {
    final failureOrStress = await decreaseStress(5);
    
    failureOrStress.fold(
      (failure) => emit(const StressError('Failed to update stress')),
      (stress) => emit(StressLoaded(stress)),
    );
  }

  Future<void> _onResetStress(
    ResetStressEvent event,
    Emitter<StressBlocState> emit,
  ) async {
    final failureOrStress = await resetStressState(NoParams());
    
    failureOrStress.fold(
      (failure) => emit(const StressError('Failed to reset stress')),
      (stress) => emit(StressLoaded(stress)),
    );
  }
}

// State Classes
abstract class StressBlocState extends Equatable {
  const StressBlocState();

  @override
  List<Object> get props => [];
}

class StressInitial extends StressBlocState {
  const StressInitial();
}

class StressLoaded extends StressBlocState {
  final StressState stressState;

  const StressLoaded(this.stressState);

  @override
  List<Object> get props => [stressState];
}

class StressError extends StressBlocState {
  final String message;

  const StressError(this.message);

  @override
  List<Object> get props => [message];
}
