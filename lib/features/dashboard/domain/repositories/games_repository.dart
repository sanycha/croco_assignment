import 'package:crocobet/core/typedefs/typedefs.dart';
import 'package:crocobet/features/dashboard/domain/entities/bet_game.dart';

/// Contract for fetching games.
abstract class GamesRepository {
  ResultFuture<List<BetGame>> fetchGames();
}
