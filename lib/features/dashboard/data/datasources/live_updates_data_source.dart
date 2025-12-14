import 'dart:async';
import 'dart:math';

import 'package:crocobet/features/dashboard/data/loaders/mock_games_loader.dart';
import 'package:crocobet/features/dashboard/domain/entities/bet_game.dart';

/// Supplies a simulated stream of live game updates by mutating mock odds data.
class LiveUpdatesDataSource {
  final _random = Random();
  List<BetGame> _gamesCache = [];

  /// Ensures mock games are loaded into memory for mutation.
  Future<void> _ensureCache() async {
    if (_gamesCache.isNotEmpty) return;
    final rawGames = await MockGamesLoader.load();
    _gamesCache = rawGames.map(BetGame.fromJson).toList(growable: false);
  }

  /// Emits periodically updated [BetGame]s with slight random odds changes.
  Stream<BetGame> liveStream({
    Duration interval = const Duration(seconds: 10),
  }) async* {
    await _ensureCache();

    // ******************** AI GENERATED CODE ************************
    while (true) {
      await Future.delayed(interval);
      if (_gamesCache.isEmpty) continue;
      final idx = _random.nextInt(_gamesCache.length);
      final game = _gamesCache[idx];
      if (game.oddList.isEmpty) continue;

      final oddIdx = _random.nextInt(game.oddList.length);
      final targetOdd = game.oddList[oddIdx];
      final delta = (_random.nextDouble() * 0.4) - 0.2;
      final newValue = (targetOdd.value + delta).clamp(1.1, 6.5);

      final newOdds = List.of(game.oddList);
      newOdds[oddIdx] = targetOdd.copyWith(
        value: double.parse(newValue.toStringAsFixed(2)),
      );
      final updated = game.copyWith(oddList: newOdds);
      _gamesCache[idx] = updated;
      yield updated;
    }
    // ******************** AI GENERATED CODE ************************
  }
}
