import 'package:go_router/go_router.dart';
import 'package:ukla_testing/presentation/screens/recipe_detail_screen.dart';
import 'package:ukla_testing/presentation/screens/recipes_list_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) {
          return const RecipesListScreen();
        },
      ),

      GoRoute(
        path: '/recipe/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return RecipeDetailScreen(recipeId: id);
        },
      ),
    ],
  );
}
