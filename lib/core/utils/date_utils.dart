class DateHelper {
  DateHelper._();

  static String _two(int n) => n.toString().padLeft(2, '0');


  static String format(DateTime d) =>
      '${_two(d.day)}/${_two(d.month)}/${d.year}';


  static String toApi(DateTime d) =>
      '${d.year}-${_two(d.month)}-${_two(d.day)}';

 
  static DateTime parse(String s) => DateTime.parse(s).toLocal();

 
  static DateTime get today {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day);
  }

  static int daysLeft(DateTime d) =>
      DateTime(d.year, d.month, d.day).difference(today).inDays;
  static DateTime get minReturn => today.add(const Duration(days: 1));

  static const int maxBorrowDays = 14;
  static DateTime get maxReturn =>
      today.add(const Duration(days: maxBorrowDays));
}