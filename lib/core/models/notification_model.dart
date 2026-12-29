class NotificationModel {
  final int id;
  final String title;
  final String body;
  final String type; // new_order أو return_reminder
  final bool isRead;
  final DateTime createdAt;

  const NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.isRead,
    required this.createdAt,
  });

  bool get isReturnReminder => type == 'return_reminder';
  bool get isNewOrder => type == 'new_order';

  factory NotificationModel.fromJson(Map<String, dynamic> j) =>
      NotificationModel(
        id: int.parse(j['id'].toString()),
        title: j['title']?.toString() ?? '',
        body: j['body']?.toString() ?? j['message']?.toString() ?? '',
        type: j['type']?.toString() ?? '',
        isRead: j['is_read'] == true || j['is_read'] == 1,
        createdAt: DateTime.tryParse('${j['created_at']}') ?? DateTime.now(),      
      );

  // لما المستخدم يفتح الإشعار نعمل نسخة جديدة مقروءة
  NotificationModel copyWith({bool? isRead}) => NotificationModel(
        id: id,
        title: title,
        body: body,
        type: type,
        isRead: isRead ?? this.isRead,
        createdAt: createdAt,
      );
}