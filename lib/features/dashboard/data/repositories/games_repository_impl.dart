import 'package:crocobet/core/typedefs/typedefs.dart';
import 'package:crocobet/features/dashboard/data/datasources/games_data_source.dart';
import 'package:crocobet/features/dashboard/data/exceptions/games_exceptions.dart';
import 'package:crocobet/features/dashboard/domain/entities/bet_game.dart';
import 'package:crocobet/features/dashboard/domain/failures/games_failure.dart';
import 'package:crocobet/features/dashboard/domain/repositories/games_repository.dart';
import 'package:either_dart/either.dart';

class GamesRepositoryImpl implements GamesRepository {
  final GamesDataSource dataSource;

  GamesRepositoryImpl(this.dataSource);

  /// Fetches games and maps data source failures to domain failures.
  @override
  ResultFuture<List<BetGame>> fetchGames() async {
    try {
      final raw = await dataSource.fetchGames();
      final games = raw.map(BetGame.fromJson).toList();
      return Right(games);
    } on GamesDataSourceException catch (e) {
      return Left(GamesFailure.server(e.message));
    } catch (_) {
      return Left(GamesFailure.server());
    }
  }
}
