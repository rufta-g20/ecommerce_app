class ApiEndpoints {
  // Base URL for FakeStoreAPI
  static const String baseUrl = 'https://fakestoreapi.com';

  // Auth
  static const String login = '$baseUrl/auth/login';

  // Products
  static const String products = '$baseUrl/products';
  static const String categories = '$baseUrl/products/categories';

  // Users
  static const String users = '$baseUrl/users';
}
