import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/utils/usecase.dart';
import '../../domain/entities/spinner_state.dart';
import '../../domain/usecases/spinner_usecases.dart';

part 'spinner_event.dart';
part 'spinner_state.dart';

class SpinnerBloc extends Bloc<SpinnerEvent, SpinnerBlocState> {
  final SpinSpinner spinSpinner;
  final UpdateSpinnerRotation updateSpinnerRotation;
  final ResetSpinner resetSpinner;
  final GetSpinnerState getSpinnerState;

  SpinnerBloc({
    required this.spinSpinner,
    required this.updateSpinnerRotation,
    required this.resetSpinner,
    required this.getSpinnerState,
  }) : super(SpinnerInitial()) {
    on<SpinEvent>(_onSpin);
    on<UpdateRotationEvent>(_onUpdateRotation);
    on<ResetSpinnerEvent>(_onReset);
    on<GetSpinnerStateEvent>(_onGetState);
  }

  Future<void> _onSpin(SpinEvent event, Emitter<SpinnerBlocState> emit) async {
    final failureOrState = await spinSpinner(event.velocity);
    
    failureOrState.fold(
      (failure) => emit(const SpinnerError('Failed to spin')),
      (state) => emit(SpinnerLoaded(state)),
    );
  }

  Future<void> _onUpdateRotation(
    UpdateRotationEvent event,
    Emitter<SpinnerBlocState> emit,
  ) async {
    final failureOrState = await updateSpinnerRotation(event.angle);
    
    failureOrState.fold(
      (failure) => emit(const SpinnerError('Failed to update rotation')),
      (state) => emit(SpinnerLoaded(state)),
    );
  }

  Future<void> _onReset(
    ResetSpinnerEvent event,
    Emitter<SpinnerBlocState> emit,
  ) async {
    final failureOrState = await resetSpinner(NoParams());
    
    failureOrState.fold(
      (failure) => emit(const SpinnerError('Failed to reset')),
      (state) => emit(SpinnerLoaded(state)),
    );
  }

  Future<void> _onGetState(
    GetSpinnerStateEvent event,
    Emitter<SpinnerBlocState> emit,
  ) async {
    final failureOrState = await getSpinnerState(NoParams());
    
    failureOrState.fold(
      (failure) => emit(const SpinnerError('Failed to get state')),
      (state) => emit(SpinnerLoaded(state)),
    );
  }
}
