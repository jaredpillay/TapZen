import 'package:get_it/get_it.dart';
import '../../features/fidget_game/data/datasources/game_local_data_source.dart';
import '../../features/fidget_game/data/repositories/game_repository_impl.dart';
import '../../features/fidget_game/domain/repositories/stress_repository.dart';
import '../../features/fidget_game/domain/repositories/spinner_repository.dart';
import '../../features/fidget_game/domain/repositories/bubble_pop_repository.dart';
import '../../features/fidget_game/domain/repositories/cube_repository.dart';
import '../../features/fidget_game/domain/usecases/stress_usecases.dart';
import '../../features/fidget_game/domain/usecases/spinner_usecases.dart';
import '../../features/fidget_game/domain/usecases/bubble_pop_usecases.dart';
import '../../features/fidget_game/domain/usecases/cube_usecases.dart';
import '../../features/fidget_game/presentation/bloc/game_bloc.dart';
import '../../features/fidget_game/presentation/bloc/spinner_bloc.dart';
import '../../features/fidget_game/presentation/bloc/bubble_pop_bloc.dart';
import '../../features/fidget_game/presentation/bloc/cube_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Blocs
  sl.registerFactory(() => StressBloc(
    decreaseStress: sl(),
    getStressState: sl(),
    resetStressState: sl(),
    updatePlayTime: sl(),
  ));
  
  sl.registerFactory(() => SpinnerBloc(
    spinSpinner: sl(),
    updateSpinnerRotation: sl(),
    resetSpinner: sl(),
    getSpinnerState: sl(),
  ));
  
  sl.registerFactory(() => BubblePopBloc(
    popBubble: sl(),
    resetBubbles: sl(),
    generateNewBubbles: sl(),
    getBubblePopState: sl(),
  ));
  
  sl.registerFactory(() => CubeBloc(
    interactWithSide: sl(),
    toggleSide: sl(),
    rotateCube: sl(),
    resetCube: sl(),
    getCubeState: sl(),
  ));

  // Use cases - Stress
  sl.registerLazySingleton(() => DecreaseStress(sl()));
  sl.registerLazySingleton(() => GetStressState(sl()));
  sl.registerLazySingleton(() => ResetStressState(sl()));
  sl.registerLazySingleton(() => UpdatePlayTime(sl()));

  // Use cases - Spinner
  sl.registerLazySingleton(() => SpinSpinner(sl()));
  sl.registerLazySingleton(() => UpdateSpinnerRotation(sl()));
  sl.registerLazySingleton(() => ResetSpinner(sl()));
  sl.registerLazySingleton(() => GetSpinnerState(sl()));

  // Use cases - Bubble Pop
  sl.registerLazySingleton(() => PopBubble(sl()));
  sl.registerLazySingleton(() => ResetBubbles(sl()));
  sl.registerLazySingleton(() => GenerateNewBubbles(sl()));
  sl.registerLazySingleton(() => GetBubblePopState(sl()));

  // Use cases - Cube
  sl.registerLazySingleton(() => InteractWithCubeSide(sl()));
  sl.registerLazySingleton(() => ToggleCubeSide(sl()));
  sl.registerLazySingleton(() => RotateCube(sl()));
  sl.registerLazySingleton(() => ResetCube(sl()));
  sl.registerLazySingleton(() => GetCubeState(sl()));

  // Repositories
  sl.registerLazySingleton<StressRepository>(
    () => StressRepositoryImpl(localDataSource: sl()),
  );
  
  sl.registerLazySingleton<SpinnerRepository>(
    () => SpinnerRepositoryImpl(localDataSource: sl()),
  );
  
  sl.registerLazySingleton<BubblePopRepository>(
    () => BubblePopRepositoryImpl(localDataSource: sl()),
  );
  
  sl.registerLazySingleton<CubeRepository>(
    () => CubeRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<GameLocalDataSource>(
    () => GameLocalDataSourceImpl(),
  );
}
