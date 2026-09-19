/// API constants — base URL, timeouts, and all endpoint paths.
class ApiEndpoints {
  ApiEndpoints._();

  // TODO: confirm exact base URL with backend
  static const String baseUrl = 'https://api.souqplus.com/api/v1';

  static const int connectTimeout = 30; // seconds
  static const int receiveTimeout = 30; // seconds

  // Auth endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register/vendor';

  // Home endpoints
  static const String banners = '/home/banners';
  static const String products = '/products';
  static const String categories = '/categories';

  // Browse store endpoints
  static String storesByCategory(String categoryId) =>
      '/categories/$categoryId/stores';
  static String storeDetails(String storeId) => '/stores/$storeId';
  static String storeProducts(String storeId) => '/stores/$storeId/products';

  // Product browse endpoints
  static String productDetails(String productId) => '/products/$productId';

  // Cart endpoints (optional server-side cart)
  static const String cart = '/cart';
  static String cartItem(String itemId) => '/cart/items/$itemId';

  // Order endpoints
  static const String orders = '/orders';

  // ─── Vendor-specific endpoints ───────────────────────────────────────────

  /// Dashboard statistics
  static const String vendorDashboard = '/vendor/dashboard';

  /// My store profile
  static const String vendorStore = '/vendor/store';

  /// My products
  static const String vendorProducts = '/vendor/products';
  static String vendorProduct(String productId) =>
      '/vendor/products/$productId';

  /// My orders
  static const String vendorOrders = '/vendor/orders';
  static String vendorOrder(String orderId) => '/vendor/orders/$orderId';
  static String vendorOrderAccept(String orderId) =>
      '/vendor/orders/$orderId/accept';
  static String vendorOrderReject(String orderId) =>
      '/vendor/orders/$orderId/reject';

  /// My notifications
  static const String vendorNotifications = '/vendor/notifications';
  static String vendorNotificationRead(String id) =>
      '/vendor/notifications/$id/read';
}
