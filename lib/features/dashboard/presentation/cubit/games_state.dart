part of 'games_cubit.dart';

/// Possible states for games loading.
enum GamesStatus { initial, loading, loaded, error }

class GamesState extends Equatable {
  final GamesStatus status;
  final List<BetGame> games;
  final int? expandedId;

  /// Aggregate state for the games list.
  const GamesState({
    required this.status,
    required this.games,
    this.expandedId,
  });

  const GamesState.initial()
    : status = GamesStatus.initial,
      games = const [],
      expandedId = null;

  GamesState copyWith({
    GamesStatus? status,
    List<BetGame>? games,
    int? expandedId,
    int? lastUpdate,
    DateTime? lastUpdateAt,
    Set<int>? updatedSinceLastView,
  }) {
    return GamesState(
      status: status ?? this.status,
      games: games ?? this.games,
      expandedId: expandedId ?? this.expandedId,
    );
  }

  @override
  List<Object?> get props => [status, games, expandedId];
}
