import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/utils/usecase.dart';
import '../../domain/entities/bubble_pop_state.dart';
import '../../domain/usecases/bubble_pop_usecases.dart';

part 'bubble_pop_event.dart';
part 'bubble_pop_state.dart';

class BubblePopBloc extends Bloc<BubblePopEvent, BubblePopBlocState> {
  final PopBubble popBubble;
  final ResetBubbles resetBubbles;
  final GenerateNewBubbles generateNewBubbles;
  final GetBubblePopState getBubblePopState;

  BubblePopBloc({
    required this.popBubble,
    required this.resetBubbles,
    required this.generateNewBubbles,
    required this.getBubblePopState,
  }) : super(BubblePopInitial()) {
    on<PopBubbleEvent>(_onPopBubble);
    on<ResetBubblesEvent>(_onReset);
    on<GenerateNewBubblesEvent>(_onGenerate);
    on<GetBubblePopStateEvent>(_onGetState);
  }

  Future<void> _onPopBubble(
    PopBubbleEvent event,
    Emitter<BubblePopBlocState> emit,
  ) async {
    final failureOrState = await popBubble(event.bubbleId);
    
    failureOrState.fold(
      (failure) => emit(const BubblePopError('Failed to pop bubble')),
      (state) => emit(BubblePopLoaded(state)),
    );
  }

  Future<void> _onReset(
    ResetBubblesEvent event,
    Emitter<BubblePopBlocState> emit,
  ) async {
    final failureOrState = await resetBubbles(NoParams());
    
    failureOrState.fold(
      (failure) => emit(const BubblePopError('Failed to reset')),
      (state) => emit(BubblePopLoaded(state)),
    );
  }

  Future<void> _onGenerate(
    GenerateNewBubblesEvent event,
    Emitter<BubblePopBlocState> emit,
  ) async {
    final failureOrState = await generateNewBubbles(NoParams());
    
    failureOrState.fold(
      (failure) => emit(const BubblePopError('Failed to generate bubbles')),
      (state) => emit(BubblePopLoaded(state)),
    );
  }

  Future<void> _onGetState(
    GetBubblePopStateEvent event,
    Emitter<BubblePopBlocState> emit,
  ) async {
    final failureOrState = await getBubblePopState(NoParams());
    
    failureOrState.fold(
      (failure) => emit(const BubblePopError('Failed to get state')),
      (state) => emit(BubblePopLoaded(state)),
    );
  }
}
