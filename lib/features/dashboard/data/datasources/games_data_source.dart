import 'package:crocobet/features/dashboard/data/exceptions/games_exceptions.dart';
import 'package:crocobet/features/dashboard/data/loaders/mock_games_loader.dart';
import 'package:crocobet/features/dashboard/domain/entities/bet_game.dart';

/// Provides game listings from the mock loader and wraps errors.
class GamesDataSource {
  Future<List<BetGame>> fetchGames() async {
    try {
      final raw = await MockGamesLoader.load();
      return raw.map(BetGame.fromJson).toList();
    } catch (e) {
      throw GamesDataSourceException(e.toString());
    }
  }
}
