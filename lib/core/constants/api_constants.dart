class ApiConstants {
  ApiConstants._(); // prevents instantiation

  static const String baseUrl = 'http://192.168.1.14:8080';

  static const String recipes = '/recipes';

  static String recipeById(int id) => '$recipes/$id';

  static Uri recipeByIdUri(int id) => Uri.parse('$baseUrl$recipes/$id');
}
