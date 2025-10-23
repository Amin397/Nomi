class ApiResult {
  int? statusCode;
  int? statusResponse;
  dynamic body;
  String? message;

  ApiResult({
    this.statusCode,
    this.statusResponse,
    this.body,
    this.message,
  });
}
