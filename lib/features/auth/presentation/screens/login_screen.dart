import 'package:crocobet/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:crocobet/features/auth/presentation/scopes/login_screen_scope.dart';
import 'package:crocobet/features/auth/presentation/viewmodels/login_view_model.dart';
import 'package:crocobet/features/auth/presentation/widgets/login_card_shell.dart';
import 'package:crocobet/features/auth/presentation/widgets/login_form.dart';
import 'package:crocobet/features/auth/presentation/widgets/login_gradient_background.dart';
import 'package:crocobet/features/auth/presentation/widgets/login_title_block.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Authentication entry screen with credential + optional biometric login.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final vm = LoginViewModel();

  @override
  void initState() {
    super.initState();
    vm.authCubit = context.read<AuthCubit>();
  }

  @override
  Widget build(BuildContext context) {
    return LoginScreenScope(
      providers: [ChangeNotifierProvider.value(value: vm)],
      child: const _LoginScreenBody(),
    );
  }
}

class _LoginScreenBody extends StatelessWidget {
  const _LoginScreenBody();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: LoginGradientBackground(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: LoginCardShell(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const LoginTitleBlock(),
                    const SizedBox(height: 20),
                    const LoginForm(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
