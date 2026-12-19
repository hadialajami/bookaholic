import 'package:get/get.dart';
import '../../core/constants/api_constants.dart';
import '../../core/models/user_model.dart';
import '../../core/services/api_service.dart';
import '../../core/services/storage_service.dart';
import '../../core/utils/validators.dart';

/// نتيجة التسجيل: مستخدم غير مفعّل + رمز التأكيد (بدون توكن)
class RegisterResult {
  final UserModel user;
  final String otp;
  const RegisterResult({required this.user, required this.otp});
}

class CustomerAuthService extends GetxService {
  final ApiService _api = Get.find<ApiService>();
  final StorageService _storage = Get.find<StorageService>();

  // الباك يتوقع الهاتف بالصفر: 0999999999
  String _apiPhone(String input) => '0${Validators.normalizePhone(input)}';

  /// 1) تسجيل: يرجّع المستخدم والرمز، وما بنحفظ أي جلسة
  Future<RegisterResult> register({
    required String fullName,
    required String phone,
    required String passcode,
    String? address,
  }) async {
    final res = await _api.post(ApiConstants.register, body: {
      'fullName': fullName.trim(),
      'phoneNu': _apiPhone(phone),
      'passcode': passcode,
      if (address != null && address.trim().isNotEmpty)
        'address': address.trim(),
    });
    final data = res.map;
    return RegisterResult(
      user: UserModel.fromJson(_userMap(data)),
      otp: data['otp'].toString(),
    );
  }

  /// 2) تأكيد الرمز (أول مرة فقط): يرجّع token + user ونحفظ الجلسة
  Future<UserModel> verify({
    required String phone,
    required String otp,
  }) async {
    final res = await _api.post(ApiConstants.verify, body: {
      'phoneNu': _apiPhone(phone),
      'otp': otp.trim(),
    });
    return _saveSession(res.map);
  }

  /// 3) دخول: هاتف + كلمة مرور (403 إذا الحساب غير مؤكد)
  Future<UserModel> login({
    required String phone,
    required String passcode,
  }) async {
    final res = await _api.post(ApiConstants.login, body: {
      'phoneNu': _apiPhone(phone),
      'passcode': passcode,
    });
    return _saveSession(res.map);
  }

  Future<void> logout() async {
    try {
      await _api.post(ApiConstants.logout);
    } catch (_) {
      // حتى لو فشل الطلب نمسح الجلسة محلياً
    } finally {
      await _storage.clearSession();
    }
  }

  Future<UserModel> fetchProfile() async {
    final res = await _api.get(ApiConstants.profile);
    final user = UserModel.fromJson(_userMap(res.map));
    await _storage.saveUser(user);
    return user;
  }

  Future<UserModel> updateProfile({
    String? fullName,
    String? phone,
    String? passcode,
    String? address,
  }) async {
    final res = await _api.put(ApiConstants.profile, body: {
      if (fullName != null) 'fullName': fullName.trim(),
      if (phone != null) 'phoneNu': _apiPhone(phone),
      if (passcode != null) 'passcode': passcode,
      if (address != null) 'address': address.trim(),
    });
    final user = UserModel.fromJson(_userMap(res.map));
    await _storage.saveUser(user);
    return user;
  }

  Future<UserModel> _saveSession(Map<String, dynamic> data) async {
    final user = UserModel.fromJson(_userMap(data));
    await _storage.saveToken(data['token'].toString());
    await _storage.saveUser(user);
    return user;
  }

  Map<String, dynamic> _userMap(Map<String, dynamic> data) =>
      data['user'] is Map
          ? Map<String, dynamic>.from(data['user'] as Map)
          : data;
}