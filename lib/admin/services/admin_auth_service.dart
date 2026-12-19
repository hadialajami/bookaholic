import 'package:get/get.dart';
import '../../core/constants/api_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../core/models/user_model.dart';
import '../../core/services/api_exception.dart';
import '../../core/services/api_service.dart';
import '../../core/services/storage_service.dart';

/// دخول وخروج صاحب المكتبة (المدير) فقط
class AdminAuthService extends GetxService {
  ApiService get _api => Get.find<ApiService>();
  StorageService get _storage => Get.find<StorageService>();

  Future<UserModel> login(String phoneNu, String password) async {
    final res = await _api.post(
      ApiConstants.login,
      body: {'phoneNu': phoneNu, 'passcode': password},
    );

    // الرد: token + بيانات المستخدم (داخل user أو بنفس المستوى)
    final data = res.map;
    final token = data['token']?.toString();
    final raw = data['user'];
    final user = UserModel.fromJson(
        raw is Map ? Map<String, dynamic>.from(raw) : data);

    if (token == null || token.isEmpty) {
      throw ApiException(message: AppStrings.serverError.tr);
    }

    // الحساب مو مدير: ما منحفظ شي ومنرفض الدخول
    if (!user.isOwner) {
      throw ApiException(statusCode: 403, message: AppStrings.notAdmin.tr);
    }

    await _storage.saveToken(token);
    await _storage.saveUser(user);
    return user;
  }

  Future<void> logout() async {
    try {
      await _api.post(ApiConstants.logout);
    } on ApiException {
      // حتى لو فشل الطلب، منخرج محلياً
    }
    await _storage.clearSession();
  }
}