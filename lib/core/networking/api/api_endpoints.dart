/// API constants — base URL, timeouts, and common endpoint paths.
class ApiEndpoints {
  ApiEndpoints._();

  // TODO: confirm exact base URL with backend
  static const String baseUrl = 'https://api.souqplus.com/api/v1';

  static const int connectTimeout = 30; // seconds
  static const int receiveTimeout = 30; // seconds

  // Auth endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static String token = "token";

  // Home endpoints
  static const String banners = '/home/banners';
  static const String products = '/products';
  static const String categories = '/categories';

  // Store endpoints
  static String storesByCategory(String categoryId) =>
      '/categories/$categoryId/stores';
  static String storeDetails(String storeId) => '/stores/$storeId';
  static String storeProducts(String storeId) => '/stores/$storeId/products';

  // Product endpoints
  static String productDetails(String productId) => '/products/$productId';

  // Cart endpoints (optional server-side cart)
  static const String cart = '/cart';
  static String cartItem(String itemId) => '/cart/items/$itemId';

  // Order endpoints
  static const String orders = '/orders';
}
