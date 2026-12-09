class ApiConstants {
  ApiConstants._();

  // ===== عنوان السيرفر (اللابتوب) =====
  // غيّر هذين السطرين فقط عند تغيّر الشبكة. (الملف مشترك: اتفقا من يعدّله)
  static const String serverHost =
      String.fromEnvironment('API_HOST', defaultValue: '192.168.1.5');
  static const String serverPort =
      String.fromEnvironment('API_PORT', defaultValue: '8000');

  static const String baseUrl = 'http://$serverHost:$serverPort/api';

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  static const String tokenKey = 'token';
  static const String userKey = 'user';
  static const String langKey = 'lang'; 

  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String profile = '/profile';

  static const String categories = '/categories';
  static const String books = '/books';
  static String book(int id) => '/books/$id';
static String booksByCategory(int id) =>
    '/categories/$id/books';
  static const String searchBooks = '/search/books';


  static const String favorites = '/favorites';
  static const String favoritesToggle = '/favorites/toggle';

  static const String orders = '/orders';
static const String myOrders = '/orders/my';
  static String orderStatus(int id) => '/orders/$id/status';
  static const String adminOrders = '/admin/orders';
  static String adminOrderPayment(int id) => '/admin/orders/$id/payment';

  static const String notifications = '/notifications';
  static String notificationRead(int id) => '/notifications/$id/read';

static const String reportBorrowed =
    '/reports/borrowed-books';

static const String reportSummary =
    '/reports/orders-summary';
    static const String updateProfile = '/profile';

    static String updateBook(int id) => '/books/$id';

static String deleteBook(int id) => '/books/$id';
static String category(int id) => '/categories/$id';
}