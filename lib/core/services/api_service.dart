import 'package:bookaholic/core/services/api_exception.dart';
import 'package:bookaholic/core/services/api_response.dart';
import 'package:dio/dio.dart' hide Response;
import 'package:get/get.dart';
import '../constants/app_strings.dart';
import 'dio_client.dart';

/// الكلاس العام للاتصال بالباك.
/// نجح الطلب: يرجّع ApiResponse
/// فشل الطلب: يرمي ApiException
class ApiService extends GetxService {
  final Dio _dio = Get.find<DioClient>().dio;

  Future<ApiResponse> get(String path, {Map<String, dynamic>? query}) async {
    try {
      final res = await _dio.get(path, queryParameters: query);
      return _check(res.data, res.statusCode);
    } on DioException catch (e) {
      throw _error(e);
    }
  }

  Future<ApiResponse> post(String path, {Object? body}) async {
    try {
      final res = await _dio.post(path, data: body);
      return _check(res.data, res.statusCode);
    } on DioException catch (e) {
      throw _error(e);
    }
  }

  Future<ApiResponse> put(String path, {Object? body}) async {
    try {
      final res = await _dio.put(path, data: body);
      return _check(res.data, res.statusCode);
    } on DioException catch (e) {
      throw _error(e);
    }
  }

  Future<ApiResponse> delete(String path) async {
    try {
      final res = await _dio.delete(path);
      return _check(res.data, res.statusCode);
    } on DioException catch (e) {
      throw _error(e);
    }
  }

  // الباك رد 200 لكن isDONE = false: نعتبره خطأ
  ApiResponse _check(dynamic body, int? code) {
    final r = ApiResponse.fromBody(body);
    if (!r.isDone) {
      throw ApiException(
        statusCode: code,
        message: r.letter ?? AppStrings.serverError.tr,
        fieldErrors: _fields(r.data),
      );
    }
    return r;
  }

  // الباك رد بخطأ (401, 403, 404, 422...) أو ما في اتصال أصلاً
  ApiException _error(DioException e) {
    final res = e.response;

    // ما في رد: السيرفر مطفأ أو الشبكة مقطوعة
    if (res == null) {
      return ApiException(message: AppStrings.serverError.tr);
    }

    final r = ApiResponse.fromBody(res.data);
    return ApiException(
      statusCode: res.statusCode,
      message: r.letter ?? AppStrings.serverError.tr,
      fieldErrors: res.statusCode == 422 ? _fields(r.data) : const {},
    );
  }

  // أخطاء 422: { "phoneNu": ["..."], "passcode": ["..."] }
  Map<String, List<String>> _fields(dynamic data) {
    if (data is! Map) return const {};
    final out = <String, List<String>>{};
    data.forEach((key, value) {
      if (value is List) {
        out[key.toString()] = value.map((e) => e.toString()).toList();
      } else if (value != null) {
        out[key.toString()] = [value.toString()];
      }
    });
    return out;
  }
    Future<ApiResponse> patch(String path, {Object? body}) async {
    try {
      final res = await _dio.patch(path, data: body);
      return _check(res.data, res.statusCode);
    } on DioException catch (e) {
      throw _error(e);
    }
  }
}