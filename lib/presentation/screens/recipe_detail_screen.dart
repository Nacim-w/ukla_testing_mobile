import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ukla_testing/app/colors/app_colors.dart';
import 'package:ukla_testing/app/styles/app_styles.dart';

import '../bloc/recipe_bloc.dart';
import '../bloc/recipe_event.dart';
import '../bloc/recipe_state.dart';
import 'loading_screen.dart';

class RecipeDetailScreen extends StatefulWidget {
  final int recipeId;

  const RecipeDetailScreen({super.key, required this.recipeId});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<RecipeBloc>().add(RecipeDetailRequested(widget.recipeId));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecipeBloc, RecipeState>(
      builder: (context, state) {
        if (state is RecipeLoading &&
            state.message.contains("Loading recipe")) {
          return const LoadingScreen();
        }

        if (state is RecipeDetailLoaded) {
          final recipe = state.recipe;

          return Scaffold(
            backgroundColor: AppColors.scaffold,
            body: CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 100,
                  pinned: true,
                  stretch: true,
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  flexibleSpace: FlexibleSpaceBar(
                    title: Text(
                      recipe.title,
                      style: AppStyles.headline4.semiBold().withColor(
                        AppColors.textPrimary.withAlpha(180),
                      ),
                    ),
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        recipe.creator?.thumbnail != null
                            ? Image.network(
                                recipe.creator!.thumbnail!,
                                fit: BoxFit.cover,
                              )
                            : Container(color: AppColors.primaryDark),
                      ],
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _SectionCard(
                          title: "Ingredients",
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: recipe.ingredients.map((ingredient) {
                              return Chip(
                                label: Text(
                                  "${ingredient.name}"
                                  "${ingredient.quantity != null ? ' • ${ingredient.quantity}' : ''}",
                                ),
                                labelStyle: AppStyles.subtitle.withColor(
                                  AppColors.textPrimary,
                                ),
                                backgroundColor: AppColors.splash,
                                side: const BorderSide(color: AppColors.border),
                              );
                            }).toList(),
                          ),
                        ),

                        const SizedBox(height: 16),

                        _SectionCard(
                          title: "Steps",
                          child: Column(
                            children: recipe.steps.map((step) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      radius: 14,
                                      backgroundColor: Colors.deepOrange,
                                      child: Text(
                                        "${step.order}",
                                        style: AppStyles.subtitle,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        step.instruction,
                                        style: AppStyles.subtitle.withColor(
                                          AppColors.textPrimary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      },
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(20),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppStyles.headline4.semiBold().withColor(AppColors.black),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
