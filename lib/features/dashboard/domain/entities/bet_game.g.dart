// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bet_game.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BetGame _$BetGameFromJson(Map<String, dynamic> json) => BetGame(
  gameId: (json['gameId'] as num).toInt(),
  homeTeam: json['homeTeam'] as String,
  awayTeam: json['awayTeam'] as String,
  oddList: json['odds'] == null
      ? const []
      : BetGame._mapToOdds(json['odds'] as Map<String, dynamic>?),
);

Map<String, dynamic> _$BetGameToJson(BetGame instance) => <String, dynamic>{
  'gameId': instance.gameId,
  'homeTeam': instance.homeTeam,
  'awayTeam': instance.awayTeam,
  'odds': instance.oddList,
};
