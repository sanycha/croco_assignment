import 'package:crocobet/features/dashboard/domain/entities/bet_game.dart';

/// Contract for streaming live game updates.
abstract class LiveUpdatesRepository {
  Stream<BetGame> liveStream();
}
