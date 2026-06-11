import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/recipe_bloc.dart';
import '../bloc/recipe_event.dart';
import '../bloc/recipe_state.dart';
import 'loading_screen.dart';

class RecipesListScreen extends StatefulWidget {
  const RecipesListScreen({super.key});

  @override
  State<RecipesListScreen> createState() => _RecipesListScreenState();
}

class _RecipesListScreenState extends State<RecipesListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<RecipeBloc>().add(const LoadRecipesRequested());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RecipeBloc, RecipeState>(
      listener: (context, state) {
        if (state is RecipeError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },

      builder: (context, state) {
        // ✅ ONLY show loading if we are ACTUALLY loading the list
        if (state is RecipeLoading) {
          return const LoadingScreen(message: "Loading recipes...");
        }

        // ✅ correct state for list
        if (state is RecipesLoaded) {
          return Scaffold(
            appBar: AppBar(title: const Text("My Recipes")),
            body: ListView.builder(
              itemCount: state.recipes.length,
              itemBuilder: (context, i) {
                final recipe = state.recipes[i];

                return ListTile(
                  title: Text(recipe.title),
                  subtitle: Text(recipe.creatorName ?? ''),
                  onTap: () {
                    context.push('/recipe/${recipe.id}');
                  },
                );
              },
            ),
          );
        }

        // ✅ IMPORTANT FIX:
        // If we came back from detail screen or import flow,
        // DO NOT show loading again — fallback to empty-safe UI

        return const Scaffold(body: Center(child: Text("No recipes loaded")));
      },
    );
  }
}
