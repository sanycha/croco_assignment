import 'package:crocobet/app.dart';
import 'package:crocobet/core/di/di.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const CrocobetApp());
}
