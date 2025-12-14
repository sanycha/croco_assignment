import 'package:crocobet/core/extensions/context_extension.dart';
import 'package:crocobet/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:crocobet/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

/// Provides scoped state/listeners for the login screen.
class LoginScreenScope extends StatelessWidget {
  final Widget child;
  final List<SingleChildWidget> providers;
  const LoginScreenScope({
    super.key,
    required this.providers,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: providers,
      child: BlocListener<AuthCubit, AuthState>(
        listenWhen: (previous, current) =>
            previous.status != current.status ||
            previous.errorMessage != current.errorMessage,
        listener: (context, state) {
          if (state.status == AuthStatus.failure &&
              state.errorMessage != null) {
            context.showErrorSnack(state.errorMessage!);
          }

          if (state.status == AuthStatus.authenticated) {
            _handlePostLogin(context, state);
          }
        },
        child: child,
      ),
    );
  }
}

Future<void> _handlePostLogin(BuildContext context, AuthState state) async {
  final authCubit = context.read<AuthCubit>();
  final allowBiometric =
      state.canUseBiometrics && !state.biometricPreferenceEnabled;

  // Prompt user to enable biometrics after first login if available.
  if (allowBiometric) {
    final enable = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Enable Face ID / Touch ID?'),
        content: const Text('Use biometrics for quicker sign in next time.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Not now'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Enable'),
          ),
        ],
      ),
    );
    if (enable == true) {
      await authCubit.enableBiometricPreference();
    } else {
      await authCubit.disableBiometricPreference();
    }
  }

  if (context.mounted) {
    context.pushReplacementTo(DashboardScreen());
  }
}
