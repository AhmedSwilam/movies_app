class BaseResponse<T> {
  final bool isSuccess;
  final T? data;
  final String? message;
  final List<String>? errors;
  final Map<String, List<String>>? propErrors;
  final int? statusCode;

  BaseResponse({
    required this.isSuccess,
    this.data,
    this.message,
    this.errors,
    this.propErrors,
    this.statusCode,
  });

  factory BaseResponse.fromJson(
      Map<String, dynamic> json,
      T Function(dynamic)? fromJsonT,
      [int? statusCode]
      ) {
    return BaseResponse<T>(
      isSuccess: json['isSuccess'] ?? false,
      data: json != null && fromJsonT != null
          ? fromJsonT(json)
          : null, // 👈 pass full json, not just json['data']
      message: json['message'],
      errors: json['errors'] != null ? List<String>.from(json['errors']) : null,
      propErrors: json['propErrors'] != null
          ? Map<String, List<String>>.from(
        json['propErrors'].map(
              (key, value) => MapEntry(key, List<String>.from(value)),
        ),
      )
          : null,
      statusCode: statusCode,
    );
  }

  // Factory constructor for successful responses
  factory BaseResponse.success({
    T? data,
    String? message,
    int? statusCode = 200,
  }) {
    return BaseResponse<T>(
      isSuccess: true,
      data: data,
      message: message,
      statusCode: statusCode,
    );
  }

  // Factory constructor for error responses
  factory BaseResponse.error({
    String? message,
    List<String>? errors,
    Map<String, List<String>>? propErrors,
    int? statusCode,
  }) {
    return BaseResponse<T>(
      isSuccess: false,
      message: message,
      errors: errors,
      propErrors: propErrors,
      statusCode: statusCode,
    );
  }

  Map<String, dynamic> toJson(Map<String, dynamic> Function(T)? toJsonT) {
    final Map<String, dynamic> result = {
      'isSuccess': isSuccess,
      'message': message,
      'errors': errors,
      'propErrors': propErrors,
      'statusCode': statusCode,
    };

    if (data != null && toJsonT != null) {
      result['data'] = toJsonT(data as T);
    } else {
      result['data'] = data;
    }

    return result;
  }

  // Convenience getters
  bool get isError => !isSuccess;
  bool get hasData => data != null;
  bool get hasErrors => errors != null && errors!.isNotEmpty;
  bool get hasPropErrors => propErrors != null && propErrors!.isNotEmpty;

  // Status code helpers
  bool get isSuccessfulStatusCode => statusCode != null && statusCode! >= 200 && statusCode! < 300;
  bool get isClientError => statusCode != null && statusCode! >= 400 && statusCode! < 500;
  bool get isServerError => statusCode != null && statusCode! >= 500;
  bool get isUnauthorized => statusCode == 401;
  bool get isForbidden => statusCode == 403;
  bool get isNotFound => statusCode == 404;

  @override
  String toString() {
    return 'BaseResponse{isSuccess: $isSuccess, statusCode: $statusCode, message: $message, hasData: $hasData, errors: $errors}';
  }
}