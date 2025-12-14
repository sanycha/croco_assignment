import 'package:crocobet/core/extensions/context_extension.dart';
import 'package:crocobet/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:crocobet/features/dashboard/presentation/cubit/games_cubit.dart';
import 'package:crocobet/features/dashboard/presentation/viewmodels/dashboard_view_model.dart';
import 'package:crocobet/features/dashboard/presentation/widgets/dashboard_app_bar.dart';
import 'package:crocobet/features/dashboard/presentation/widgets/game_list_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

/// Dashboard host screen that wires up cubits and content.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final DashboardViewModel vm = DashboardViewModel();

  @override
  void initState() {
    super.initState();
    vm.setBuildContext(context);
    vm.setAuthCubit(context.read<AuthCubit>());
  }

  @override
  void dispose() {
    vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: vm),
        BlocProvider.value(value: vm.gamesCubit),
        BlocProvider.value(value: vm.liveUpdatesCubit),
      ],
      child: _DashboardContent(),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent();

  @override
  Widget build(BuildContext context) {
    final vm = context.read<DashboardViewModel>();
    return Scaffold(
      appBar: const DashboardAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.sports_soccer,
                  size: 32,
                  color: context.theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Live Sports Odds',
                  style: context.theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                if (vm.user?.firstName != null)
                  Text(
                    'Hi, ${vm.user?.firstName}',
                    style: context.theme.textTheme.bodyMedium,
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<GamesCubit, GamesState>(
                builder: (context, state) {
                  switch (state.status) {
                    case GamesStatus.loading:
                      return const Center(child: CircularProgressIndicator());
                    case GamesStatus.error:
                      return const Center(child: Text('Failed to load games'));
                    case GamesStatus.loaded:
                      return GamesList();
                    default:
                      return const SizedBox.shrink();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
