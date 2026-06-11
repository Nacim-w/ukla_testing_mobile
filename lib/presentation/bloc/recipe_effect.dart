abstract class RecipeEffect {}

class NavigateToRecipeDetail extends RecipeEffect {
  final int id;
  NavigateToRecipeDetail(this.id);
}
