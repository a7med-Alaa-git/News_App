import 'package:dio/dio.dart';
import 'package:news_app/core/api/api_consumer.dart';
import 'package:news_app/core/error/exceptioms.dart';

class DioConsumer extends ApiConsumer {
  final Dio dio;

  new({required this.dio});

  @override
  Future<dynamic> get(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParametiers,
  }) async {
    try {
      final respons = await dio.get(
        path,
        data: data,
        queryParameters: queryParametiers,
      );
      return respons.data;
    } on DioException catch (e) {
      handleDioException(e);
    }
  }

}

// https://newsapi.org/v2/top-headlines?apiKey=a68f68c6ba484697a189d0ff16567d67&q=sports
