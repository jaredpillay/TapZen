import '../models/stress_state_model.dart';
import '../models/spinner_state_model.dart';
import '../models/bubble_pop_state_model.dart';
import '../models/cube_state_model.dart';

abstract class GameLocalDataSource {
  Future<StressStateModel> getStressState();
  Future<StressStateModel> saveStressState(StressStateModel state);
  
  Future<SpinnerStateModel> getSpinnerState();
  Future<SpinnerStateModel> saveSpinnerState(SpinnerStateModel state);
  
  Future<BubblePopStateModel> getBubblePopState();
  Future<BubblePopStateModel> saveBubblePopState(BubblePopStateModel state);
  
  Future<CubeStateModel> getCubeState();
  Future<CubeStateModel> saveCubeState(CubeStateModel state);
}

class GameLocalDataSourceImpl implements GameLocalDataSource {
  StressStateModel _stressState = StressStateModel(
    stressLevel: 50,
    totalPlayTime: 0,
    lastPlayTime: DateTime.now(),
  );

  SpinnerStateModel _spinnerState = const SpinnerStateModel(
    rotationAngle: 0,
    velocity: 0,
    spinCount: 0,
    isSpinning: false,
  );

  BubblePopStateModel _bubblePopState = BubblePopStateModel(
    bubbles: List.generate(
      12,
      (index) => BubbleModel(id: 'bubble_$index', isPopped: false),
    ),
    poppedCount: 0,
    score: 0,
  );

  CubeStateModel _cubeState = const CubeStateModel(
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

  @override
  Future<StressStateModel> getStressState() async {
    return _stressState;
  }

  @override
  Future<StressStateModel> saveStressState(StressStateModel state) async {
    _stressState = state;
    return _stressState;
  }

  @override
  Future<SpinnerStateModel> getSpinnerState() async {
    return _spinnerState;
  }

  @override
  Future<SpinnerStateModel> saveSpinnerState(SpinnerStateModel state) async {
    _spinnerState = state;
    return _spinnerState;
  }

  @override
  Future<BubblePopStateModel> getBubblePopState() async {
    return _bubblePopState;
  }

  @override
  Future<BubblePopStateModel> saveBubblePopState(
      BubblePopStateModel state) async {
    _bubblePopState = state;
    return _bubblePopState;
  }

  @override
  Future<CubeStateModel> getCubeState() async {
    return _cubeState;
  }

  @override
  Future<CubeStateModel> saveCubeState(CubeStateModel state) async {
    _cubeState = state;
    return _cubeState;
  }
}
