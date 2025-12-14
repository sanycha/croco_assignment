import 'dart:async';

import 'package:crocobet/core/di/di.dart';
import 'package:crocobet/core/extensions/context_extension.dart';
import 'package:crocobet/features/auth/domain/entities/user.dart';
import 'package:crocobet/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:crocobet/features/auth/presentation/screens/login_screen.dart';
import 'package:crocobet/features/dashboard/presentation/cubit/games_cubit.dart';
import 'package:crocobet/features/dashboard/presentation/cubit/live_updates_cubit.dart';
import 'package:flutter/material.dart';

/// Coordinates dashboard-level state and shared controllers/cubits for the view.
class DashboardViewModel extends ChangeNotifier {
  late final AuthCubit authCubit;
  late final GamesCubit gamesCubit = sl<GamesCubit>()..loadGames();
  late final LiveUpdatesCubit liveUpdatesCubit = sl<LiveUpdatesCubit>()
    ..start();
  late final BuildContext context;

  final sportScrollController = ScrollController();
  final Map<int, GlobalKey> sportListItems = {};

  /// Registers a key for a game item to enable scroll-to-view.
  void putSportListItem(int gameId) {
    sportListItems.putIfAbsent(gameId, () => GlobalKey());
  }

  User? get user => authCubit.state.user;

  /// Sets the auth cubit reference for reuse.
  void setAuthCubit(AuthCubit cubit) {
    authCubit = cubit;
  }

  /// Captures the build context for navigation/snacks.
  void setBuildContext(BuildContext ctx) {
    context = ctx;
  }

  /// Toggles biometric preference and informs the user.
  Future<void> toggleBiometric() async {
    final enabled = authCubit.state.biometricPreferenceEnabled;
    if (enabled) {
      await authCubit.disableBiometricPreference();
      context.showSuccessSnack('Biometrics disabled');
    } else {
      await authCubit.enableBiometricPreference();
      context.showSuccessSnack('Biometrics enabled');
    }
  }

  /// Logs out and navigates to the login screen.
  Future<void> logout() async {
    await authCubit.logout();
    if (context.mounted) {
      await context.pushAndRemoveAll(const LoginScreen());
    }
  }

  /// Ensures a given game tile is scrolled into view.
  void ensureSportItemVisible(int gameId) {
    final key = sportListItems[gameId];
    if (key == null) return;
    final ctx = key.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    unawaited(gamesCubit.close());
    unawaited(liveUpdatesCubit.close());
    sportScrollController.dispose();
    super.dispose();
  }
}
