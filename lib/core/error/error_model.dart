class ErrorModel {
  final String message;
  final int status;

  ErrorModel({required this.message, required this.status});

  factory ErrorModel.fromJson(Map<String, dynamic> fromJson) {
    return ErrorModel(message: fromJson['message'], status: fromJson['status']);
  }
}
