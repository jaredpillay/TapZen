import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/utils/usecase.dart';
import '../../domain/entities/cube_state.dart';
import '../../domain/usecases/cube_usecases.dart';

part 'cube_event.dart';
part 'cube_state.dart';

class CubeBloc extends Bloc<CubeEvent, CubeBlocState> {
  final InteractWithCubeSide interactWithSide;
  final ToggleCubeSide toggleSide;
  final RotateCube rotateCube;
  final ResetCube resetCube;
  final GetCubeState getCubeState;

  CubeBloc({
    required this.interactWithSide,
    required this.toggleSide,
    required this.rotateCube,
    required this.resetCube,
    required this.getCubeState,
  }) : super(CubeInitial()) {
    on<InteractWithSideEvent>(_onInteract);
    on<ToggleSideEvent>(_onToggle);
    on<RotateCubeEvent>(_onRotate);
    on<ResetCubeEvent>(_onReset);
    on<GetCubeStateEvent>(_onGetState);
  }

  Future<void> _onInteract(
    InteractWithSideEvent event,
    Emitter<CubeBlocState> emit,
  ) async {
    final failureOrState = await interactWithSide(event.sideId);
    
    failureOrState.fold(
      (failure) => emit(const CubeError('Failed to interact')),
      (state) => emit(CubeLoaded(state)),
    );
  }

  Future<void> _onToggle(
    ToggleSideEvent event,
    Emitter<CubeBlocState> emit,
  ) async {
    final failureOrState = await toggleSide(event.sideId);
    
    failureOrState.fold(
      (failure) => emit(const CubeError('Failed to toggle')),
      (state) => emit(CubeLoaded(state)),
    );
  }

  Future<void> _onRotate(
    RotateCubeEvent event,
    Emitter<CubeBlocState> emit,
  ) async {
    final failureOrState = await rotateCube(event.sideId);
    
    failureOrState.fold(
      (failure) => emit(const CubeError('Failed to rotate')),
      (state) => emit(CubeLoaded(state)),
    );
  }

  Future<void> _onReset(
    ResetCubeEvent event,
    Emitter<CubeBlocState> emit,
  ) async {
    final failureOrState = await resetCube(NoParams());
    
    failureOrState.fold(
      (failure) => emit(const CubeError('Failed to reset')),
      (state) => emit(CubeLoaded(state)),
    );
  }

  Future<void> _onGetState(
    GetCubeStateEvent event,
    Emitter<CubeBlocState> emit,
  ) async {
    final failureOrState = await getCubeState(NoParams());
    
    failureOrState.fold(
      (failure) => emit(const CubeError('Failed to get state')),
      (state) => emit(CubeLoaded(state)),
    );
  }
}
