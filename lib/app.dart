import 'package:crocobet/core/di/di.dart';
import 'package:crocobet/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:crocobet/features/auth/presentation/screens/login_screen.dart';
// import 'package:crocobet/features/auth/presentation/viewmodels/login_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class CrocobetApp extends StatelessWidget {
  const CrocobetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [BlocProvider(create: (_) => sl<AuthCubit>()..initialize())],
      child: MaterialApp(
        title: 'Crocobet experimental',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 94, 65, 242),
          ),
          scaffoldBackgroundColor: Colors.grey.shade50,
        ),
        home: const LoginScreen(),
      ),
    );
  }
}
