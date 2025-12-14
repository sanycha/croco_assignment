import 'package:crocobet/features/dashboard/data/exceptions/games_exceptions.dart';
import 'package:crocobet/features/dashboard/data/loaders/mock_games_loader.dart';

/// Provides game listings from the mock loader and wraps errors.
class GamesDataSource {
  Future<List<Map<String, dynamic>>> fetchGames() {
    try {
      return MockGamesLoader.load();
    } catch (e) {
      throw GamesDataSourceException(e.toString());
    }
  }
}
