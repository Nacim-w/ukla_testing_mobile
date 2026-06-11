import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ukla_testing/app/colors/app_colors.dart';
import 'package:ukla_testing/app/styles/app_styles.dart';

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
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: Center(
          child: Text("My Recipes", style: AppStyles.headline4.bold()),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: recipes.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final recipe = recipes[i];

          return _RecipeCard(
            title: recipe.title,
            subtitle: recipe.creatorName ?? "Unknown creator",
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
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message, style: AppStyles.caption)),
          );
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

        return Scaffold(
          backgroundColor: const Color(0xFFF6F6F6),
          body: Center(
            child: Text("No recipes loaded", style: AppStyles.subtitle),
          ),
        );
      },
    );
  }
}

class _RecipeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _RecipeCard({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(5),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.splash,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.restaurant_menu, color: AppColors.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppStyles.headline4.semiBold().withColor(
                        AppColors.textPrimary.withAlpha(180),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: AppStyles.subtitle.withColor(
                        AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.textHint,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
