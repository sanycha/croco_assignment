import 'package:crocobet/features/dashboard/presentation/cubit/games_cubit.dart';
import 'package:crocobet/features/dashboard/presentation/viewmodels/dashboard_view_model.dart';
import 'package:crocobet/features/dashboard/presentation/widgets/game_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Scrollable list of games that reacts to expansion changes.
class GamesList extends StatefulWidget {
  const GamesList({super.key});

  @override
  State<GamesList> createState() => _GamesListState();
}

class _GamesListState extends State<GamesList> {
  @override
  Widget build(BuildContext context) {
    final vm = context.read<DashboardViewModel>();
    final gamesCubit = context.read<GamesCubit>();

    // Keep expanded item visible when state changes.
    return BlocListener<GamesCubit, GamesState>(
      listenWhen: (prev, curr) => prev.expandedId != curr.expandedId,
      listener: (context, state) {
        final expandedId = state.expandedId;
        if (expandedId != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            vm.ensureSportItemVisible(expandedId);
          });
        }
      },
      child: ListView.separated(
        controller: vm.sportScrollController,
        itemCount: gamesCubit.state.games.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final game = gamesCubit.state.games[index];
          final expanded = gamesCubit.state.expandedId == game.gameId;

          vm.putSportListItem(game.gameId);

          return GameTile(
            key: vm.sportListItems[game.gameId],
            game: game,
            expanded: expanded,
            onToggle: () => gamesCubit.expand(game.gameId),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
