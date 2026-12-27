import '../../core/models/book_model.dart';
import '../../core/models/category_model.dart';

/// true = بيانات تجريبية محلية، false = من الباك (عبر الـ services)
const bool kUseDummyData = true;

class DummyData {
  DummyData._();

  static const List<CategoryModel> _cats = [
    CategoryModel(id: 1, arabicType: 'روايات', englishType: 'Novels'),
    CategoryModel(id: 2, arabicType: 'تاريخ', englishType: 'History'),
    CategoryModel(id: 3, arabicType: 'علوم', englishType: 'Science'),
    CategoryModel(id: 4, arabicType: 'برمجة', englishType: 'Programming'),
    CategoryModel(id: 5, arabicType: 'فلسفة', englishType: 'Philosophy'),
    CategoryModel(id: 6, arabicType: 'أدب', englishType: 'Literature'),
  ];

  static const List<BookModel> books = [
    BookModel(
        id: 1,
        title: 'Clean Code',
        author: 'Robert C. Martin',
        categoryId: 4,
        categoryName: 'برمجة',
        quantity: 5,
        price: 2.0,
        description:
            'دليل عملي لكتابة شيفرة نظيفة سهلة القراءة والصيانة، يشرح مبادئ التسمية وتصميم الدوال والتعامل مع الأخطاء.',
        available: true),
    BookModel(
        id: 2,
        title: 'Flutter in Action',
        author: 'Eric Windmill',
        categoryId: 4,
        categoryName: 'برمجة',
        quantity: 5,
        price: 2.5,
        description: 'دليل عملي لبناء تطبيقات الموبايل باستخدام Flutter.',
        available: true),
    BookModel(
        id: 3,
        title: 'Database System Concepts',
        author: 'Abraham Silberschatz',
        categoryId: 4,
        categoryName: 'برمجة',
        quantity: 3,
        price: 3.0,
        description: 'مرجع شامل في مفاهيم أنظمة قواعد البيانات.',
        available: true),
    BookModel(
        id: 4,
        title: 'مئة عام من العزلة',
        author: 'غابرييل غارسيا ماركيز',
        categoryId: 1,
        categoryName: 'روايات',
        quantity: 4,
        price: 1.5,
        description: 'ملحمة عائلة بوينديا عبر سبعة أجيال في بلدة ماكوندو.',
        available: true),
    BookModel(
        id: 5,
        title: 'الأسود يليق بك',
        author: 'أحلام مستغانمي',
        categoryId: 1,
        categoryName: 'روايات',
        quantity: 2,
        price: 1.5,
        description: 'رواية عن الحب والفقد والانتقام.',
        available: true),
    BookModel(
        id: 6,
        title: 'عالم صوفي',
        author: 'جوستاين غاردر',
        categoryId: 5,
        categoryName: 'فلسفة',
        quantity: 0,
        price: 2.0,
        description: 'رواية تعرض تاريخ الفلسفة عبر رسائل غامضة تصل لفتاة.',
        available: false),
  ];

  /// التصنيفات مع عدد الكتب محسوباً من القائمة أعلاه
  static List<CategoryModel> get categories => _cats
      .map((c) => c.copyWith(
          booksCount: books
              .where((b) => b.categoryId == c.id && b.isAvailable)
              .length))
      .toList();

  /// ترتيب «الأكثر استعارة» التجريبي
  static List<BookModel> get popular {
    const order = [4, 5, 1, 2, 3, 6];
    return [for (final id in order) books.firstWhere((b) => b.id == id)];
    
  }
}/// للتجربة فقط: يتخطى شاشة الدخول ويفتح الرئيسية مباشرة. اجعله false عند الربط.
const bool kSkipAuth = true;