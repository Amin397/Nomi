class ApiResult {
  int? statusCode;
  int? statusResponse;
  Map<String, dynamic>? body;
  String? message;

  ApiResult({
    this.statusCode,
    this.statusResponse,
    this.body,
    this.message,
  });
}
