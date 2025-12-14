/// Tests for the AuthRepository implementation, covering success and failure mappings.
import 'package:crocobet/core/config/app_config.dart';
import 'package:crocobet/core/errors/failure.dart';
import 'package:crocobet/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:crocobet/features/auth/data/datasources/biometric_auth_data_source.dart';
import 'package:crocobet/features/auth/data/datasources/user_local_data_source.dart';
import 'package:crocobet/features/auth/data/exceptions/mock_auth_exceptions.dart';
import 'package:crocobet/features/auth/data/loaders/mock_user_loader.dart';
import 'package:crocobet/features/auth/data/models/login_credentials.dart';
import 'package:crocobet/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:crocobet/features/auth/domain/entities/auth_session.dart';

import 'package:crocobet/features/auth/domain/repositories/auth_repository.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';

final sl = GetIt.instance;

// Mocked data sources
class MockAuthRemoteDataSource extends Mock implements AuthRemoteDataSource {}

class MockBiometricAuthDataSource extends Mock
    implements BiometricAuthDataSource {}

class MockUserLocalDataSource extends Mock implements UserLocalDataSource {}

final LoginCredentials credentials = LoginCredentials(
  username: AppConfig.demoUsername,
  password: AppConfig.demoPassword,
);

final authRepository = sl<AuthRepository>();
final mockedRemoteDataSource = sl<AuthRemoteDataSource>();
final mockedUserLocalDataSource = sl<UserLocalDataSource>();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {});

  // setup for all test methods
  setUpAll(() {
    sl.registerLazySingleton<AuthRemoteDataSource>(
      () => MockAuthRemoteDataSource(),
    );

    sl.registerLazySingleton<BiometricAuthDataSource>(
      () => MockBiometricAuthDataSource(),
    );

    sl.registerLazySingleton<UserLocalDataSource>(
      () => MockUserLocalDataSource(),
    );

    sl.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        remoteDataSource: sl(),
        biometricDataSource: sl(),
        userLocalDataSource: sl(),
      ),
    );
  });

  // setup for every single test runs
  setUp(() {});

  testWidgets('Successfull authentication with credentials', (tester) async {
    // Fake data
    final user = await MockUserLoader.load();
    when(
      () => mockedRemoteDataSource.login(credentials),
    ).thenAnswer((_) async => user);

    when(
      () => mockedUserLocalDataSource.saveUser(user),
    ).thenAnswer((_) async {});

    final authSession = await authRepository.loginWithCredentials(
      credentials: credentials,
    );

    expect(authSession.isRight, isTrue);
    expect(authSession.fold((_) => null, (s) => s), isA<AuthSession>());
    verify(() => mockedRemoteDataSource.login(credentials)).called(1);
    verify(() => mockedUserLocalDataSource.saveUser(user)).called(1);
  });

  testWidgets('Incorrect credentials', (tester) async {
    when(() => mockedRemoteDataSource.login(credentials)).thenThrow(
      InvalidCredentialsException(
        'User or password does not match the configured credentials.',
      ),
    );

    final authSession = await authRepository.loginWithCredentials(
      credentials: credentials,
    );

    expect(authSession.isLeft, isTrue);
    expect(authSession.fold((s) => s, (_) => null), isA<Failure>());
    verify(() => mockedRemoteDataSource.login(credentials)).called(1);
  });
}
