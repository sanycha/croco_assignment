import 'package:crocobet/features/dashboard/domain/entities/bet_game.dart';
import 'package:equatable/equatable.dart';

/// Holds the latest live-updated game snapshot.
class LiveUpdatesState extends Equatable {
  final BetGame? latest;

  const LiveUpdatesState({this.latest});

  LiveUpdatesState copyWith({BetGame? latest}) {
    return LiveUpdatesState(latest: latest ?? this.latest);
  }

  @override
  List<Object?> get props => [latest];
}
