import '../constants/app_enums.dart';

class UserModel {
  final int id;
  final String fullName;
  final String phoneNu;
  final UserRole role;
  final String? address;
  final bool isActive;

  const UserModel({
    required this.id,
    required this.fullName,
    required this.phoneNu,
    required this.role,
    this.address,
    this.isActive = true,
  });

  bool get isOwner => role == UserRole.owner;

  factory UserModel.fromJson(Map<String, dynamic> j) => UserModel(
        id: int.parse(j['id'].toString()),
        fullName: j['fullName']?.toString() ?? '',
        phoneNu: j['phoneNu']?.toString() ?? '',
        role: UserRole.fromString(j['role']?.toString() ?? ''),
        address: j['address']?.toString(),
        isActive: j.containsKey('isActive')
            ? (j['isActive'] == true || j['isActive'] == 1)
            : true,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'fullName': fullName,
        'phoneNu': phoneNu,
        'role': role.apiValue,
        'address': address,
        'isActive': isActive,
      };

  UserModel copyWith({String? fullName, String? phoneNu, String? address}) =>
      UserModel(
        id: id,
        fullName: fullName ?? this.fullName,
        phoneNu: phoneNu ?? this.phoneNu,
        role: role,
        address: address ?? this.address,
        isActive: isActive,
      );
}