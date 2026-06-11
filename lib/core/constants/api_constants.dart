class ApiConstants {
  static const String baseUrl = 'http://192.168.1.14:8080';
  static const String recipesEndpoint = '/recipes';
  static String recipeByIdEndpoint(int id) => '/recipes/$id';
}
