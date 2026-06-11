import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/recipe_bloc.dart';
import '../bloc/recipe_event.dart';
import '../bloc/recipe_state.dart';
import '../bloc/recipe_effect.dart';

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

    final bloc = context.read<RecipeBloc>();

    bloc.add(const LoadRecipesRequested());

    bloc.effects.listen((effect) {
      if (effect is ShowImportLoading) {
        context.push('/import');
      }

      if (effect is NavigateToRecipeDetail) {
        context.pop();
        context.push('/recipe/${effect.id}');
      }
    });
  }

  Widget _buildList(List recipes) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Recipes")),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, i) {
          final recipe = recipes[i];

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
        final bloc = context.read<RecipeBloc>();

        if (state is RecipeLoading &&
            state.message.contains("Loading recipes")) {
          return const LoadingScreen(message: "Loading recipes...");
        }

        if (state is RecipesLoaded) {
          return _buildList(state.recipes);
        }

        final cached = bloc.cachedRecipes;
        if (cached != null) {
          return _buildList(cached);
        }

        return const Scaffold(body: Center(child: Text("No recipes loaded")));
      },
    );
  }
}
