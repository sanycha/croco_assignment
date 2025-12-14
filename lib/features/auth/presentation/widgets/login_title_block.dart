import 'package:crocobet/core/config/app_config.dart';
import 'package:crocobet/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

/// Header block showing login title and demo credentials hint.
class LoginTitleBlock extends StatelessWidget {
  const LoginTitleBlock({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Log In',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 12),
        Text(
          'Use credentials ${AppConfig.demoUsername} / ${AppConfig.demoPassword}.',
          style: TextStyle(color: context.theme.colorScheme.outline),
        ),
      ],
    );
  }
}
