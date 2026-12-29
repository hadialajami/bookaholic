class ApiConstants {
  ApiConstants._();

  // التشغيل: flutter run --dart-define=API_HOST=192.168.1.5
  //  - محاكي أندرويد:        API_HOST=10.0.2.2
  //  - جهاز حقيقي:           API_HOST=<IP اللابتوب من ipconfig>
  //  - لوحة المدير (ويب):    API_HOST=127.0.0.1
  static const String serverHost =
      String.fromEnvironment('API_HOST', defaultValue: '192.168.137.235');
  static const String serverPort =
      String.fromEnvironment('API_PORT', defaultValue: '8000');

  // // رابط كامل (مثل ngrok). إذا انعطى، بيُستعمل بدل HOST و PORT
  // static const String _apiUrl = String.fromEnvironment('API_URL');
  static const String _apiUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'https://zipping-syrup-monetize.ngrok-free.dev/api',
  );
  static const String baseUrl =
      _apiUrl != '' ? _apiUrl : 'http://$serverHost:$serverPort/api';

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  static const String tokenKey = 'token';
  static const String userKey = 'user';
  static const String langKey = 'lang';

  // الحسابات
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
    static const String verify = '/auth/verify'; // POST {phoneNu, otp}
  static const String profile = '/profile';

  // التصنيفات
  static const String categories = '/categories';
  static String category(int id) => '/categories/$id';
  static String booksByCategory(int id) => '/categories/$id/books';

  // الكتب
  static const String books = '/books';
  static String book(int id) => '/books/$id';
  static const String searchBooks = '/search/books'; // ?search=

  // المفضلة
  static const String favorites = '/favorites';
  static const String favoritesToggle = '/favorites/toggle';

   // الطلبات (مستعير)
  static const String orders = '/orders';
  static const String myOrders = '/orders/my';

  // الإشعارات
  static const String notifications = '/notifications';
  static String notificationRead(int id) => '/notifications/$id/read';

  static const String adminOrders = '/admin/orders';
  static String adminOrderStatus(int id) => '/admin/orders/$id/status';
  static String adminOrderPayment(int id) => '/admin/orders/$id/payment';
  static const String reportBorrowed = '/reports/borrowed-books';
  static const String reportOrders = '/reports/orders-summary';
}