enum AdminNotificationType { newOrder, outOfStock, returnReminder }

class AdminNotificationModel {
  final int id;
  final AdminNotificationType type;
  final bool isRead;
  final int? orderId;
  final String? borrower;
  final int? booksCount;
  final String? bookTitle;
  final DateTime? date;

  const AdminNotificationModel({
    required this.id,
    required this.type,
    this.isRead = false,
    this.orderId,
    this.borrower,
    this.booksCount,
    this.bookTitle,
    this.date,
  });

  AdminNotificationModel copyWith({bool? isRead}) => AdminNotificationModel(
        id: id,
        type: type,
        isRead: isRead ?? this.isRead,
        orderId: orderId,
        borrower: borrower,
        booksCount: booksCount,
        bookTitle: bookTitle,
        date: date,
      );
}