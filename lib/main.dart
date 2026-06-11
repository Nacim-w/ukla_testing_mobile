import 'package:flutter/material.dart';
import 'package:ukla_testing/app/app.dart';
import 'package:ukla_testing/core/di/injection_container.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(const RecipeApp());
}
