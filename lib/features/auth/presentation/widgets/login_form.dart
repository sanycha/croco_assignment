import 'package:crocobet/core/shared_widgets/inputs/outlined_input.dart';
import 'package:crocobet/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:crocobet/features/auth/presentation/viewmodels/login_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Login form with username/password fields and biometric trigger.
class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<LoginViewModel>();
    final authCubit = context.watch<AuthCubit>();
    final state = authCubit.state;
    return Form(
      key: vm.formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          OutlinedInput(
            controller: vm.usernameController,
            label: 'Username',
            hint: vm.usernameController.text.isEmpty
                ? null
                : vm.usernameController.text,
            validator: vm.validateUsername,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 14),
          OutlinedInput(
            controller: vm.passwordController,
            label: 'Password',
            hint: '•••••••',
            obscureText: vm.obscurePassword,
            suffixLabel: vm.obscurePassword ? 'Show' : 'Hide',
            onSuffixTap: vm.togglePasswordVisibility,
            validator: vm.validatePassword,
            onFieldSubmitted: (_) => vm.submitForm(),
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: state.isLoading ? null : () => vm.submitForm(),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF3B82F6),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: state.status == AuthStatus.loading
                ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.4,
                      color: Colors.white,
                    ),
                  )
                : const Text(
                    'Log In',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                  ),
          ),
          const SizedBox(height: 12),
          if (state.canUseBiometrics && state.biometricPreferenceEnabled)
            OutlinedButton.icon(
              onPressed: (!state.canUseBiometrics || state.biometricInProgress)
                  ? null
                  : () => authCubit.loginWithBiometrics(),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: state.biometricInProgress
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2.4),
                    )
                  : const Icon(Icons.fingerprint, size: 28),
              label: const Text(
                'Login with Biometrics',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          if (!state.biometricPreferenceEnabled && state.canUseBiometrics)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                'Enable Face ID / Touch ID after login to see the button here.',
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
