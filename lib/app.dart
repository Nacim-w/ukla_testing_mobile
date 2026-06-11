import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ukla_testing/core/services/share_intent_service.dart';

import 'core/di/injection_container.dart';
import 'core/router/go_router_setup.dart';

import 'presentation/bloc/recipe_bloc.dart';

class RecipeApp extends StatefulWidget {
  const RecipeApp({super.key});

  @override
  State<RecipeApp> createState() => _RecipeAppState();
}

class _RecipeAppState extends State<RecipeApp> {
  late final RecipeBloc bloc;
  final ShareIntentService _shareIntentService = ShareIntentService();

  @override
  void initState() {
    super.initState();

    print("🟢 RecipeApp started");

    bloc = getIt<RecipeBloc>();

    // 🔥 THIS IS WHAT YOU ARE MISSING
    _shareIntentService.init(bloc);
  }

  @override
  void dispose() {
    _shareIntentService.dispose();
    bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: bloc,
      child: MaterialApp.router(routerConfig: AppRouter.router),
    );
  }
}
