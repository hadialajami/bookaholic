import '../constants/app_enums.dart';

class UserModel {
  final int id;
  final String fullName;
  final String phone;
  final UserRole role;
  final String? avatar;

  const UserModel({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.role,
    this.avatar,
  });

  bool get isLibrarian => role == UserRole.librarian;

  factory UserModel.fromJson(Map<String, dynamic> j) => UserModel(
        id: int.parse(j['id'].toString()),
        fullName: j['full_name']?.toString() ?? '',
        phone: j['phone']?.toString() ?? '',
        role: UserRole.fromString(j['role']?.toString() ?? ''),
        avatar: j['avatar']?.toString(),
      );

  // لازم لنحفظ المستخدم بالتخزين المحلي
  Map<String, dynamic> toJson() => {
        'id': id,
        'full_name': fullName,
        'phone': phone,
        'role': role.apiValue,
        'avatar': avatar,
      };

  UserModel copyWith({String? fullName, String? phone, String? avatar}) =>
      UserModel(
        id: id,
        fullName: fullName ?? this.fullName,
        phone: phone ?? this.phone,
        role: role,
        avatar: avatar ?? this.avatar,
      );
}