/// Standard API error response model.
class ApiErrorModel {
  final String message;
  final int? statusCode;
  final Map<String, dynamic>? errors;

  const ApiErrorModel({
    required this.message,
    this.statusCode,
    this.errors,
  });

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) {
    return ApiErrorModel(
      message: json['message'] as String? ?? 'Unknown error occurred',
      statusCode: json['statusCode'] as int?,
      errors: json['errors'] as Map<String, dynamic>?,
    );
  }
}
