import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../constants/api_constants.dart';
import '../constants/app_routes.dart';
import 'storage_service.dart';

/// إعداد dio فقط: الهيدرات والتوكن واللغة ومعالجة انتهاء الجلسة (401)
class DioClient extends GetxService {
  late final Dio dio;
  late final StorageService _storage;
  bool _handlingExpiry = false;

  DioClient init() {
    _storage = Get.find<StorageService>();
    dio = Dio(BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: ApiConstants.connectTimeout,
      receiveTimeout: ApiConstants.receiveTimeout,
      headers: {'Accept': 'application/json'},
    ));

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        options.headers['Accept-Language'] = _storage.lang;
        final token = _storage.token;
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (err, handler) {
        if (err.response?.statusCode == 401) _onSessionExpired();
        handler.next(err);
      },
    ));
    return this;
  }

  void _onSessionExpired() {
    if (_handlingExpiry || !_storage.hasSession) return;
    _handlingExpiry = true;
    final wasOwner = _storage.user?.isOwner ?? false;
    _storage.clearSession().whenComplete(() {
      Get.offAllNamed(wasOwner ? AppRoutes.adminLogin : AppRoutes.login);
      _handlingExpiry = false;
    });
  }
}