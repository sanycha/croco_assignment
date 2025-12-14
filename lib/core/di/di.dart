import 'package:crocobet/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:crocobet/features/auth/data/datasources/biometric_auth_data_source.dart';
import 'package:crocobet/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:crocobet/features/auth/domain/repositories/auth_repository.dart';
import 'package:crocobet/features/auth/domain/usecases/check_biometric_availability.dart';
import 'package:crocobet/features/auth/domain/usecases/clear_session.dart';
import 'package:crocobet/features/auth/domain/usecases/get_saved_session.dart';
import 'package:crocobet/features/auth/domain/usecases/login_with_biometrics.dart';
import 'package:crocobet/features/auth/domain/usecases/login_with_credentials.dart';
import 'package:crocobet/features/auth/data/datasources/user_local_data_source.dart';
import 'package:crocobet/core/settings/settings.dart';
import 'package:crocobet/core/storage/storage.dart';
import 'package:crocobet/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:crocobet/features/auth/presentation/viewmodels/login_view_model.dart';
import 'package:crocobet/features/dashboard/data/datasources/games_data_source.dart';
import 'package:crocobet/features/dashboard/data/repositories/games_repository_impl.dart';
import 'package:crocobet/features/dashboard/domain/repositories/games_repository.dart';
import 'package:crocobet/features/dashboard/presentation/cubit/games_cubit.dart';
import 'package:crocobet/features/dashboard/data/datasources/live_updates_data_source.dart';
import 'package:crocobet/features/dashboard/data/repositories/live_updates_repository_impl.dart';
import 'package:crocobet/features/dashboard/domain/repositories/live_updates_repository.dart';
import 'package:crocobet/features/dashboard/presentation/cubit/live_updates_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:local_auth/local_auth.dart';

/// Global service locator configuration using GetIt.
final sl = GetIt.instance;

Future<void> configureDependencies() async {
  sl.registerLazySingleton<LocalAuthentication>(() => LocalAuthentication());
  sl.registerLazySingleton<Settings>(() => Settings());
  sl.registerLazySingleton<Storage>(() => Storage());
  await sl<Storage>().ensureInitialized();

  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSource());
  sl.registerLazySingleton<BiometricAuthDataSource>(
    () => BiometricAuthDataSource(sl()),
  );
  sl.registerLazySingleton<UserLocalDataSource>(
    () => UserLocalDataSource(sl()),
  );

  sl.registerLazySingleton<GamesDataSource>(() => GamesDataSource());
  sl.registerLazySingleton<GamesRepository>(() => GamesRepositoryImpl(sl()));
  sl.registerLazySingleton<LiveUpdatesDataSource>(
    () => LiveUpdatesDataSource(),
  );
  sl.registerLazySingleton<LiveUpdatesRepository>(
    () => LiveUpdatesRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      biometricDataSource: sl(),
      userLocalDataSource: sl(),
    ),
  );

  sl.registerFactory(() => LoginWithCredentials(sl()));
  sl.registerFactory(() => LoginWithBiometrics(sl()));
  sl.registerFactory(() => CheckBiometricAvailability(sl()));
  sl.registerFactory(() => GetSavedSession(sl()));
  sl.registerFactory(() => ClearSession(sl()));

  sl.registerFactory(() => AuthCubit(sl(), sl(), sl(), sl(), sl(), sl()));
  sl.registerFactory(() => GamesCubit(sl()));
  sl.registerFactory(() => LiveUpdatesCubit(sl()));
  sl.registerFactory(() => LoginViewModel());
}
