import 'package:news_app/core/api/end_point.dart';

class ErrorModel {
  final String message;
  final int status;

  ErrorModel({required this.message, required this.status});

  factory ErrorModel.fromJson(Map<String, dynamic> fromJson) {
    return ErrorModel(
      message: fromJson[ApiKeys.errorMessage],
      status: fromJson[ApiKeys.status],
    );
  }
}
