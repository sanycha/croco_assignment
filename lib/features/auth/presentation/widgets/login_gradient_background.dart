import 'package:flutter/material.dart';

/// Gradient backdrop for the login screen.
class LoginGradientBackground extends StatelessWidget {
  final Widget child;

  const LoginGradientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFE8E7FF),
            Color(0xFFF8E7FF),
            Color(0xFFE4F0FF),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: child,
    );
  }
}
