import 'dart:async';

import 'package:crocobet/core/errors/failure.dart';
import 'package:crocobet/features/dashboard/domain/entities/bet_game.dart';
import 'package:crocobet/features/dashboard/domain/repositories/games_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'games_state.dart';

/// Loads games and manages expanded game selection.
class GamesCubit extends Cubit<GamesState> {
  final GamesRepository _repository;

  GamesCubit(this._repository) : super(const GamesState.initial());

  /// Loads games from the repository and updates state with the first expanded.
  Future<void> loadGames() async {
    if (state.status == GamesStatus.loading) return;
    emit(state.copyWith(status: GamesStatus.loading));

    try {
      final result = await _repository.fetchGames();
      result.fold(
        // Failed to load games
        (Failure failure) => emit(state.copyWith(status: GamesStatus.error)),

        // Success loaded
        (List<BetGame> games) {
          emit(
            state.copyWith(
              status: GamesStatus.loaded,
              games: games,
              expandedId: games.isNotEmpty ? games.first.gameId : null,
            ),
          );
        },
      );
    } catch (_) {
      emit(state.copyWith(status: GamesStatus.error));
    }
  }

  /// Marks a game as expanded.
  void expand(int gameId) {
    emit(state.copyWith(expandedId: gameId));
  }
}
