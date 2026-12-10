import 'package:bookaholic/core/services/api_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../constants/api_constants.dart';
import '../models/user_model.dart';

class StorageService extends GetxService {
  late final GetStorage _box;


  Future<StorageService> init() async {
    await GetStorage.init();
    _box = GetStorage();
    return this;
  }


  String? get token => _box.read<String>(ApiConstants.tokenKey);
  Future<void> saveToken(String t) => _box.write(ApiConstants.tokenKey, t);


  UserModel? get user {
    final raw = _box.read(ApiConstants.userKey);
    if (raw == null) return null;
    return UserModel.fromJson(Map<String, dynamic>.from(raw as Map));
  }

  Future<void> saveUser(UserModel u) =>
      _box.write(ApiConstants.userKey, u.toJson());


  String get lang => _box.read<String>(ApiConstants.langKey) ?? 'ar';
  Future<void> saveLang(String code) => _box.write(ApiConstants.langKey, code);

  bool get hasSession => token != null;


  Future<void> clearSession() async {
    await _box.remove(ApiConstants.tokenKey);
    await _box.remove(ApiConstants.userKey);
  }
}