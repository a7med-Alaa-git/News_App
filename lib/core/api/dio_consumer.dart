import 'package:dio/dio.dart';
import 'package:news_app/core/api/api_consumer.dart';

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
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          // TODO: Handle this case.
          throw UnimplementedError();
        case DioExceptionType.sendTimeout:
          // TODO: Handle this case.
          throw UnimplementedError();
        case DioExceptionType.receiveTimeout:
          // TODO: Handle this case.
          throw UnimplementedError();
        case DioExceptionType.badCertificate:
          // TODO: Handle this case.
          throw UnimplementedError();
        case DioExceptionType.badResponse:
          // TODO: Handle this case.
          throw UnimplementedError();
        case DioExceptionType.cancel:
          // TODO: Handle this case.
          throw UnimplementedError();
        case DioExceptionType.connectionError:
          // TODO: Handle this case.
          throw UnimplementedError();
        case DioExceptionType.unknown:
          // TODO: Handle this case.
          throw UnimplementedError();
        case DioExceptionType.transformTimeout:
          // TODO: Handle this case.
          throw UnimplementedError();
      }
    }
  }


}
