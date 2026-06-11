class ApiConstants {
  // Android emulator → use 10.0.2.2 for host localhost
  // Physical device → use your machine's LAN IP e.g. 192.168.x.x
  static const String baseUrl = 'http://192.168.1.14:8080';
  static const String recipesEndpoint = '/recipes';
  static String recipeByIdEndpoint(int id) => '/recipes/$id';
}
