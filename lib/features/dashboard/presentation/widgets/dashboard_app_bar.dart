import 'package:crocobet/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:crocobet/features/dashboard/presentation/viewmodels/dashboard_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

/// App bar for the dashboard with biometric toggle and logout actions.
class DashboardAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DashboardAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final vm = context.read<DashboardViewModel>();
    final authState = context.select((AuthCubit cb) => cb.state);
    final canUseBiometrics = authState.canUseBiometrics;
    return AppBar(
      title: const Text('Dashboard'),
      actions: [
        PopupMenuButton<String>(
          onSelected: (value) async {
            switch (value) {
              case 'toggle_bio':
                await vm.toggleBiometric();
                break;
              case 'logout':
                await vm.logout();
                break;
            }
          },
          itemBuilder: (context) => [
            if (canUseBiometrics)
              PopupMenuItem(
                value: 'toggle_bio',
                child: Text(
                  authState.biometricPreferenceEnabled
                      ? 'Disable Face ID / Touch ID'
                      : 'Enable Face ID / Touch ID',
                ),
              ),
            const PopupMenuItem(value: 'logout', child: Text('Logout')),
          ],
        ),
      ],
    );
  }
}
