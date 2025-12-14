import 'dart:async';

import 'package:crocobet/features/dashboard/domain/entities/bet_game.dart';
import 'package:crocobet/features/dashboard/domain/repositories/live_updates_repository.dart';
import 'package:crocobet/features/dashboard/presentation/cubit/live_updates_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Bridges live update stream into UI state.
class LiveUpdatesCubit extends Cubit<LiveUpdatesState> {
  final LiveUpdatesRepository _repository;
  StreamSubscription<BetGame>? _sub;

  LiveUpdatesCubit(this._repository) : super(const LiveUpdatesState());

  /// Starts listening to live updates and emits latest game snapshot.
  void start() {
    _sub?.cancel();
    _sub = _repository.liveStream().listen((game) {
      emit(state.copyWith(latest: game));
    });
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
