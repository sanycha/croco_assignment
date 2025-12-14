import 'package:crocobet/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';

/// Holds form controllers/logic for the login screen.
class LoginViewModel extends ChangeNotifier {
  LoginViewModel();

  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  late final AuthCubit authCubit;

  bool obscurePassword = true;

  /// Validate and trigger auth via the cubit.
  void submitForm() {
    if (!(formKey.currentState?.validate() ?? false)) return;

    authCubit.login(usernameController.text.trim(), passwordController.text);
  }

  /// Toggles password field obscuring.
  void togglePasswordVisibility() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  /// Validates username input.
  String? validateUsername(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Username is required';
    }
    return null;
  }

  /// Validates password input.
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
