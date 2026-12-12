/// شكل رد الباك دائماً:
/// {
///   "isDONE": true أو false,
///   "letter": "رسالة",
///   "data": ...
/// }
class ApiResponse {
  final bool isDone; // نجح الطلب؟
  final String? letter; // الرسالة
  final dynamic data; // البيانات (ممكن Map أو List أو null)

  ApiResponse({required this.isDone, this.letter, this.data});

  // يحوّل الـ JSON القادم من الباك إلى ApiResponse
  factory ApiResponse.fromBody(dynamic body) {
    if (body is Map) {
      return ApiResponse(
        isDone: body['isDONE'] == true,
        letter: body['letter']?.toString(),
        data: body['data'],
      );
    }
    // رد غير متوقع
    return ApiResponse(isDone: false, letter: null, data: null);
  }

  // إذا كانت data كائن واحد (مثل كتاب أو مستخدم)
  Map<String, dynamic> get map {
    if (data is Map) return Map<String, dynamic>.from(data as Map);
    return {};
  }

  // إذا كانت data قائمة (مثل قائمة كتب)
  List get list {
    if (data is List) return data as List;
    return [];
  }
}