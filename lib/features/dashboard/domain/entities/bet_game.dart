import 'package:crocobet/features/dashboard/domain/entities/odd.dart';
import 'package:equatable/equatable.dart';
// ignore: depend_on_referenced_packages
import 'package:json_annotation/json_annotation.dart';

part 'bet_game.g.dart';

@JsonSerializable()
class BetGame extends Equatable {
  final int gameId;
  final String homeTeam;
  final String awayTeam;
  @JsonKey(name: 'odds', fromJson: _mapToOdds)
  final List<Odd> oddList;

  const BetGame({
    required this.gameId,
    required this.homeTeam,
    required this.awayTeam,
    this.oddList = const [],
  });

  factory BetGame.fromJson(Map<String, dynamic> json) =>
      _$BetGameFromJson(json);

  /// Serializes this game back to JSON.
  Map<String, dynamic> toJson() => _$BetGameToJson(this);

  /// Returns a copy with optionally replaced odds list.
  BetGame copyWith({List<Odd>? oddList}) {
    return BetGame(
      gameId: gameId,
      homeTeam: homeTeam,
      awayTeam: awayTeam,
      oddList: oddList ?? this.oddList,
    );
  }

  @override
  List<Object?> get props => [gameId, homeTeam, awayTeam, oddList];

  /// Maps the raw odds map from the API into a list of [Odd] entities.
  static List<Odd> _mapToOdds(Map<String, dynamic>? map) {
    if (map == null) return const [];
    return map.entries
        .map(
          (entry) =>
              Odd(label: entry.key, value: (entry.value as num).toDouble()),
        )
        .toList();
  }
}
