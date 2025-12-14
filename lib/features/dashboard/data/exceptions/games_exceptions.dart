/// Base exception for games data source failures.
class GamesDataSourceException implements Exception {
  final String message;

  const GamesDataSourceException(this.message);
}
