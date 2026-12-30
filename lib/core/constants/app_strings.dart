class AppStrings {
  AppStrings._();

  // عام
  static const String appName = 'app_name';
  static const String ok = 'ok';
  static const String cancel = 'cancel';
  static const String retry = 'retry';
  static const String loading = 'loading';
  static const String serverError = 'server_error';


  // الدخول والتسجيل
  static const String login = 'login';
  static const String register = 'register';
  static const String logout = 'logout';
  static const String phone = 'phone';
  static const String password = 'password';
  static const String confirmPassword = 'confirm_password';
  static const String fullName = 'full_name';
  static const String sendCode = 'send_code';
  static const String noAccount = 'no_account';
  static const String newAccount = 'new_account';
  static const String haveAccount = 'have_account';
  static const String loginHint = 'login_hint';
  static const String registerHint = 'register_hint';
  static const String sendFailed = 'send_failed';

    static const String verify = 'verify';
  static const String invalidOtp = 'invalid_otp';
  static const String otpNoticeTitle = 'otp_notice_title';
  static const String otpNoticeBody = 'otp_notice_body';
  static const String accountActive = 'account_active';
  // حالات الطلب والدفع
  static const String preparing = 'preparing';
  static const String sent = 'sent';
  static const String delivered = 'delivered';
  static const String paid = 'paid';
  static const String unpaid = 'unpaid';

  // الأدوار
  static const String borrower = 'borrower';
  static const String librarian = 'librarian';

    // رسائل التحقق
  static const String required = 'required';
  static const String invalidPhone = 'invalid_phone';
  static const String shortPassword = 'short_password';
  static const String passwordMismatch = 'password_mismatch';

    static const String invalidQuantity = 'invalid_quantity';
  static const String invalidPrice = 'invalid_price';

    // لوحة المدير
  static const String adminPanel = 'admin_panel';
  static const String libraryManager = 'library_manager';
  static const String navDashboard = 'nav_dashboard';
  static const String navBooks = 'nav_books';
  static const String navCategories = 'nav_categories';
  static const String navRequests = 'nav_requests';
  static const String navBorrowers = 'nav_borrowers';
  static const String navReports = 'nav_reports';
    // المدير: لوحة المعلومات والتصنيفات
  static const String save = 'save';
  static const String delete = 'delete';
  static const String viewAll = 'view_all';
  static const String statTotalBooks = 'stat_total_books';
  static const String statAvailableCopies = 'stat_available_copies';
  static const String statNewOrders = 'stat_new_orders';
  static const String statBorrowedNow = 'stat_borrowed_now';
  static const String latestRequests = 'latest_requests';
  static const String latestNotifications = 'latest_notifications';
  static const String booksByCategory = 'books_by_category';
  static const String colOrder = 'col_order';
  static const String colBorrower = 'col_borrower';
  static const String colBooks = 'col_books';
  static const String colDate = 'col_date';
  static const String colStatus = 'col_status';
  static const String notifNewOrder = 'notif_new_order';
  static const String notifFrom = 'notif_from';
  static const String booksCount = 'books_count';
  static const String noBooks = 'no_books';
  static const String categoriesCount = 'categories_count';
  static const String noCategories = 'no_categories';
  static const String addCategory = 'add_category';
  static const String editCategory = 'edit_category';
  static const String categoryNameAr = 'category_name_ar';
  static const String categoryNameEn = 'category_name_en';
  static const String categoryExists = 'category_exists';
  static const String categoryHasBooks = 'category_has_books';
  static const String deleteCategoryTitle = 'delete_category_title';
  static const String deleteCategoryText = 'delete_category_text';
  static const String categorySaved = 'category_saved';
  static const String categoryDeleted = 'category_deleted';

  // دخول المدير
  static const String adminLoginTitle = 'admin_login_title';
  static const String adminLoginSubtitle = 'admin_login_subtitle';
  static const String adminLoginHint = 'admin_login_hint';
  static const String notAdmin = 'not_admin';

    static const String logoutConfirmTitle = 'logout_confirm_title';
  static const String logoutConfirmText = 'logout_confirm_text';

    // إدارة الكتب
  static const String booksInLibrary = 'books_in_library';
  static const String searchBooksHint = 'search_books_hint';
  static const String filterAll = 'filter_all';
  static const String addBook = 'add_book';
  static const String editBook = 'edit_book';
  static const String colBook = 'col_book';
  static const String colCategory = 'col_category';
  static const String colQuantity = 'col_quantity';
  static const String colPrice = 'col_price';
  static const String colActions = 'col_actions';
  static const String inStock = 'in_stock';
  static const String outOfStock = 'out_of_stock';
  static const String bookName = 'book_name';
  static const String bookAuthor = 'book_author';
  static const String bookCategory = 'book_category';
  static const String bookQuantity = 'book_quantity';
  static const String bookPrice = 'book_price';
  static const String bookDescription = 'book_description';
  static const String saveBook = 'save_book';
  static const String bookNameRequired = 'book_name_required';
  static const String authorRequired = 'author_required';
  static const String categoryRequired = 'category_required';
  static const String descriptionRequired = 'description_required';
  static const String bookSaved = 'book_saved';
  static const String bookDeleted = 'book_deleted';
  static const String deleteBookTitle = 'delete_book_title';
  static const String deleteBookText = 'delete_book_text';

    // التنقل والرئيسية
  static const String navHome = 'nav_home';

  static const String navFavorites = 'nav_favorites';
  static const String navOrders = 'nav_orders';
  static const String navAccount = 'nav_account';
  static const String helloUser = 'hello_user';
  static const String whatToRead = 'what_to_read';
  static const String searchHint = 'search_hint';
  static const String bookOfWeek = 'book_of_week';
  static const String borrowNow = 'borrow_now';
  static const String categories = 'categories';

  static const String mostBorrowed = 'most_borrowed';
  static const String comingSoon = 'coming_soon';

  // شاشة التأكيد
  static const String otpTitle = 'otp_title';
  static const String otpSubtitle = 'otp_subtitle';
  static const String confirmCode = 'confirm_code';
  static const String yourCode = 'your_code';

    // عدّاد الكتب
  static const String noBooksYet = 'no_books_yet';
  static const String oneBook = 'one_book';
  static const String twoBooks = 'two_books';
  static const String nBooks = 'n_books';
  static const String nBooksMany = 'n_books_many';

  // التصنيفات وكتب التصنيف
  static const String chooseCategory = 'choose_category';
  static const String searchInCategory = 'search_in_category';
  static const String sortBy = 'sort_by';
  static const String sortNewest = 'sort_newest';
  static const String sortName = 'sort_name';
  static const String sortPrice = 'sort_price';
  static const String emptyCategoryTitle = 'empty_category_title';
  static const String emptyCategorySub = 'empty_category_sub';
  static const String browseOther = 'browse_other';

  // البحث
  static const String searchPlaceholder = 'search_placeholder';
  static const String recentSearches = 'recent_searches';
  static const String browseByCategory = 'browse_by_category';
  static const String all = 'all';
  static const String resultsFound = 'results_found';
  static const String noResultsTitle = 'no_results_title';
  static const String noResultsSub = 'no_results_sub';
  static const String clearSearch = 'clear_search';

  // تفاصيل الكتاب
  static const String bookDetails = 'book_details';
  static const String copiesAvailable = 'copies_available';
  static const String borrowPrice = 'borrow_price';
  static const String maxPeriod = 'max_period';
  static const String daysN = 'days_n';
  static const String aboutBook = 'about_book';
  static const String availableForBorrow = 'available_for_borrow';
  static const String unavailableNow = 'unavailable_now';
  static const String addToCart = 'add_to_cart';
  static const String notifyMe = 'notify_me';
  static const String available = 'available';
  static const String unavailable = 'unavailable';
    // طلبات الاستعارة
  static const String requestsSubtitle = 'requests_subtitle';
  static const String filterAllOrders = 'filter_all_orders';
  static const String colRequestDate = 'col_request_date';
  static const String colNearestReturn = 'col_nearest_return';
  static const String colAmount = 'col_amount';
  static const String colOrderStatus = 'col_order_status';
  static const String colPayment = 'col_payment';
  static const String noRequests = 'no_requests';
  static const String requestTitle = 'request_title';
  static const String createdOn = 'created_on';
  static const String borrowerInfo = 'borrower_info';
  static const String borrowerName = 'borrower_name';
  static const String deliveryAddress = 'delivery_address';
  static const String booksAndReturn = 'books_and_return';
  static const String qtyReturn = 'qty_return';
  static const String totalAmount = 'total_amount';
  static const String paymentTitle = 'payment_title';
  static const String paymentMethod = 'payment_method';
  static const String confirmPayment = 'confirm_payment';
  static const String paymentConfirmText = 'payment_confirm_text';
  static const String paymentChanged = 'payment_changed';
  static const String changeStatusTitle = 'change_status_title';
  static const String currentStatus = 'current_status';
  static const String confirmStatusTitle = 'confirm_status_title';
  static const String confirmStatusText = 'confirm_status_text';
  static const String confirmStatusStockText = 'confirm_status_stock_text';
  static const String confirmChange = 'confirm_change';
  static const String statusChanged = 'status_changed';
  static const String statusChangedStock = 'status_changed_stock';
    // المستعيرون
  static const String borrowersCount = 'borrowers_count';
  static const String colPhone = 'col_phone';
  static const String colTotalOrders = 'col_total_orders';
  static const String colCurrentOrders = 'col_current_orders';
  static const String colReturnedBooks = 'col_returned_books';
  static const String orderHistory = 'order_history';
  static const String noBorrowers = 'no_borrowers';
  // التقارير
  static const String reportsSubtitle = 'reports_subtitle';
  static const String periodLabel = 'period_label';
  static const String last30 = 'last_30';
  static const String last3m = 'last_3m';
  static const String last6m = 'last_6m';
  static const String exportPdf = 'export_pdf';
  static const String exportSoon = 'export_soon';
  static const String borrowedBooksChart = 'borrowed_books_chart';
  static const String ordersChart = 'orders_chart';
  static const String sampleData = 'sample_data';
  static const String topBooks = 'top_books';
  static const String borrowsCount = 'borrows_count';
  static const String ordersByStatus = 'orders_by_status';
  // الإشعارات
  static const String notificationsTitle = 'notifications_title';
  static const String markAllRead = 'mark_all_read';
  static const String notifOutOfStock = 'notif_out_of_stock';
  static const String notifOutOfStockBody = 'notif_out_of_stock_body';
  static const String notifReturnSoon = 'notif_return_soon';
  static const String notifReturnBody = 'notif_return_body';
  static const String noNotifications = 'no_notifications';
    static const String otpNoticeShort = 'otp_notice_short';

      static const String accTitle = 'acc_title';
  static const String accEdit = 'acc_edit';
  static const String accLanguage = 'acc_language';
  static const String accLogout = 'acc_logout';
  static const String accLogoutTitle = 'acc_logout_title';
  static const String accLogoutBody = 'acc_logout_body';
  static const String accCancel = 'acc_cancel';
  static const String accSave = 'acc_save';
  static const String accSaved = 'acc_saved';
  static const String accFullName = 'acc_full_name';
  static const String accAddress = 'acc_address';
  static const String accNameRequired = 'acc_name_required';
    static const String cartTitle = 'cart_title';
  static const String cartEmpty = 'cart_empty';
  static const String cartEmptyHint = 'cart_empty_hint';
  static const String cartAdded = 'cart_added';
  static const String cartUnavailable = 'cart_unavailable';
  static const String cartMaxQty = 'cart_max_qty';
  static const String cartAddress = 'cart_address';
  static const String cartAddressHint = 'cart_address_hint';
  static const String cartAddressRequired = 'cart_address_required';
  static const String cartPaymentCod = 'cart_payment_cod';
  static const String cartTotalBooks = 'cart_total_books';
  static const String cartConfirm = 'cart_confirm';
  static const String cartOrderDone = 'cart_order_done';

  static const String nameEmpty = 'v_name_empty';
  static const String nameNoText = 'v_name_no_text';
  static const String authorEmpty = 'v_author_empty';
  static const String authorDigits = 'v_author_digits';
  static const String authorNoText = 'v_author_no_text';
  static const String descEmpty = 'v_desc_empty';
  static const String textTooShort = 'v_text_too_short';
  static const String textTooLong = 'v_text_too_long';
  static const String bookExists = 'v_book_exists';
  static const String qtyEmpty = 'v_qty_empty';
  static const String qtyNegative = 'v_qty_negative';
  static const String qtyDecimal = 'v_qty_decimal';
  static const String qtyNotNumber = 'v_qty_not_number';
  static const String qtyTooLarge = 'v_qty_too_large';
  static const String priceEmpty = 'v_price_empty';
  static const String priceNegative = 'v_price_negative';
  static const String priceZero = 'v_price_zero';
  static const String priceComma = 'v_price_comma';
  static const String priceNotNumber = 'v_price_not_number';
  static const String priceTooLarge = 'v_price_too_large';
  static const String catArEmpty = 'v_cat_ar_empty';
  static const String catArOnly = 'v_cat_ar_only';
  static const String catEnEmpty = 'v_cat_en_empty';
  static const String catEnOnly = 'v_cat_en_only';
  static const String phoneEmpty = 'v_phone_empty';
  static const String phoneChars = 'v_phone_chars';
  static const String phoneStart = 'v_phone_start';
  static const String phoneShort = 'v_phone_short';
  static const String phoneLong = 'v_phone_long';
  static const String passEmpty = 'v_pass_empty';

    static const String ordersTitle = 'orders_title';
  static const String ordersEmpty = 'orders_empty';
  static const String ordersEmptyHint = 'orders_empty_hint';
  static const String ordersTrack = 'orders_track';

}