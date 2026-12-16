import 'package:dio/dio.dart';
import 'package:news_app/core/api/api_consumer.dart';
import 'package:news_app/core/api/api_interceptor.dart';
import 'package:news_app/core/api/end_point.dart';
import 'package:news_app/core/error/exceptioms.dart';

class DioConsumer extends ApiConsumer {
  final Dio dio;

  DioConsumer({required this.dio}) {
    dio.options.baseUrl = EndPoint.baseUrl;
    dio.interceptors.add(ApiInterceptor());
    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestBody: true,
        requestHeader: true,
        responseBody: true,
        responseHeader: true,
        error: true,
      ),
    );
  }

  @override
  Future<dynamic> get(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParametiers,
    bool isFormData = false,
  }) async {
    try {
      final respons = await dio.get(
        path,
        data: isFormData ? FormData.fromMap(data) : data,
        queryParameters: queryParametiers,
      );
      return respons.data;
    } on DioException catch (e) {
      handleDioException(e);
    }
  }
}

// https://newsapi.org/v2/top-headlines?apiKey=a68f68c6ba484697a189d0ff16567d67&q=sports
