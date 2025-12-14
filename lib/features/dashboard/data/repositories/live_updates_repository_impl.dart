import 'package:crocobet/features/dashboard/data/datasources/live_updates_data_source.dart';
import 'package:crocobet/features/dashboard/domain/entities/bet_game.dart';
import 'package:crocobet/features/dashboard/domain/repositories/live_updates_repository.dart';

class LiveUpdatesRepositoryImpl implements LiveUpdatesRepository {
  final LiveUpdatesDataSource dataSource;

  LiveUpdatesRepositoryImpl(this.dataSource);

  /// Forwards the simulated live updates stream.
  @override
  Stream<BetGame> liveStream() => dataSource.liveStream();
}
