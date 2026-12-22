import '../../core/constants/app_enums.dart';
import '../../core/models/book_model.dart';
import '../../core/models/category_model.dart';
import '../../core/models/order_item_model.dart';
import '../../core/models/order_model.dart';

/// بيانات وهمية مؤقتة لحد ما نربط الخادم.
/// لما تجهز الخدمات (book_service / order_service...) بتنحذف هالملف.
class AdminDummyData {
  AdminDummyData._();
  // أرقام هواتف المستعيرين (وهمية) حسب الاسم
  static const Map<String, String> phones = {
    'رنا خوري': '0955662410',
    'سامر العلي': '0944118355',
    'ليلى حداد': '0933221904',
    'نبال الأحمد': '0912345678',
  };
  
  static final List<CategoryModel> categories = [
    CategoryModel(
      id: 1,
      arabicType: 'روايات',
      englishType: 'Novels',
      booksCount: 2,
    ),
    CategoryModel(
      id: 2,
      arabicType: 'تاريخ',
      englishType: 'History',
      booksCount: 1,
    ),
    CategoryModel(
      id: 3,
      arabicType: 'علوم',
      englishType: 'Science',
      booksCount: 1,
    ),
    CategoryModel(
      id: 4,
      arabicType: 'برمجة',
      englishType: 'Programming',
      booksCount: 3,
    ),
    CategoryModel(
      id: 5,
      arabicType: 'أدب',
      englishType: 'Literature',
      booksCount: 0,
    ),
    CategoryModel(
      id: 6,
      arabicType: 'فلسفة',
      englishType: 'Philosophy',
      booksCount: 1,
    ),
  ];

  static BookModel _book(
    int id,
    String title,
    String author,
    int catId,
    String cat,
    int qty,
    double price,
  ) => BookModel(
    id: id,
    title: title,
    author: author,
    categoryId: catId,
    categoryName: cat,
    quantity: qty,
    price: price,
    description: '',
    available: qty > 0,
  );

  static final List<BookModel> books = [
    _book(1, 'Clean Code', 'Robert C. Martin', 4, 'برمجة', 5, 2),
    _book(2, 'Flutter in Action', 'Eric Windmill', 4, 'برمجة', 3, 2.5),
    _book(
      3,
      'Database System Concepts',
      'Abraham Silberschatz',
      4,
      'برمجة',
      2,
      3,
    ),
    _book(4, 'مئة عام من العزلة', 'غابرييل غارسيا ماركيز', 1, 'روايات', 6, 1.5),
    _book(5, 'الأسود يليق بك', 'أحلام مستغانمي', 1, 'روايات', 4, 1.5),
    _book(6, 'العاقل', 'يوفال نوح هراري', 2, 'تاريخ', 2, 2),
    _book(7, 'موجز تاريخ الزمن', 'ستيفن هوكينغ', 3, 'علوم', 1, 2),
    _book(8, 'عالم صوفي', 'جوستاين غاردر', 6, 'فلسفة', 0, 2),
  ];

  static OrderItemModel _item(
    int id,
    int bookId,
    String title,
    DateTime ret,
    double price,
  ) => OrderItemModel(
    id: id,
    bookId: bookId,
    bookTitle: title,
    quantity: 1,
    dateReturn: ret,
    price: price,
  );

  static OrderModel _order(
    int id,
    String name,
    OrderStatus status,
    PaymentStatus pay,
    DateTime date,
    List<OrderItemModel> items,
  ) => OrderModel(
    id: id,
    userId: id,
    userName: name,
    address: 'حمص، الإنشاءات، شارع الحضارة، بناء 12',
    paymentInfo: 'الدفع عند الاستلام',
    status: status,
    paymentStatus: pay,
    createdAt: date,
    items: items,
  );

  static final List<OrderModel> orders = [
    _order(
      1044,
      'رنا خوري',
      OrderStatus.preparing,
      PaymentStatus.unpaid,
      DateTime(2026, 11, 28),
      [_item(1, 2, 'Flutter in Action', DateTime(2026, 12, 10), 2.5)],
    ),
    _order(
      1043,
      'سامر العلي',
      OrderStatus.preparing,
      PaymentStatus.unpaid,
      DateTime(2026, 11, 27),
      [
        _item(2, 4, 'مئة عام من العزلة', DateTime(2026, 12, 9), 1.5),
        _item(3, 5, 'الأسود يليق بك', DateTime(2026, 12, 9), 1.5),
      ],
    ),
    _order(
      1042,
      'ليلى حداد',
      OrderStatus.preparing,
      PaymentStatus.unpaid,
      DateTime(2026, 11, 26),
      [
        _item(4, 1, 'Clean Code', DateTime(2026, 12, 6), 2),
        _item(5, 3, 'Database System Concepts', DateTime(2026, 12, 13), 3),
      ],
    ),
    _order(
      1041,
      'نبال الأحمد',
      OrderStatus.sent,
      PaymentStatus.unpaid,
      DateTime(2026, 11, 24),
      [
        _item(6, 6, 'العاقل', DateTime(2026, 12, 6), 2),
        _item(7, 7, 'موجز تاريخ الزمن', DateTime(2026, 12, 6), 2),
      ],
    ),
    _order(
      1038,
      'نبال الأحمد',
      OrderStatus.delivered,
      PaymentStatus.paid,
      DateTime(2026, 11, 2),
      [_item(8, 3, 'Database System Concepts', DateTime(2026, 11, 16), 3)],
    ),
  ];
}
