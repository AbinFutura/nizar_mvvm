class ApiEndpoints {
  static const String baseUrl = "https://fakestoreapi.com";
  static const String products = "/products";

  //notes api endpoints

  static const String notebaseUrl =
      'https://flutter-notes-class-api.onrender.com';

  //auth endpoints
  static const String signup = '/auth/signup';
  static const String login = '/auth/login';
  static const String refresh = '/auth/refresh';
  static const String logout = '/auth/logout';

  //notes

  static const String notes = '/notes';

  static String noteById(String id) {
    return '/notes/$id';
  }
}
