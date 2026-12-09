class ApiResponse {
  final String? message;
  final dynamic data; 

  const ApiResponse({this.message, this.data});


  factory ApiResponse.fromBody(dynamic body) {
    if (body is Map<String, dynamic>) {
      return ApiResponse(
        message: body['message']?.toString(),
        data: body.containsKey('data') ? body['data'] : body,
      );
    }
    return ApiResponse(data: body);
  }

  Map<String, dynamic> get map =>
      data is Map<String, dynamic> ? data as Map<String, dynamic> : {};


  List get list {
    if (data is List) return data as List;
    if (data is Map && (data as Map)['data'] is List) {
      return (data as Map)['data'] as List;
    }
    return [];
  }
}