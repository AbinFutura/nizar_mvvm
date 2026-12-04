import 'package:dio/dio.dart';

class DioClient {
  final Dio dio;

  DioClient({
    required String baseUrl,
  }) : dio = Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(seconds: 60),
            sendTimeout: const Duration(seconds: 30),
            headers: {
              'Accept': 'application/json',
            },
          ),
        );

  // GET
  Future<Response> get(
    String endpoint, {
    Options? options,
  }) async {
    return await dio.get(
      endpoint,
      options: options,
    );
  }

  // POST
  Future<Response> post(
    String endpoint, {
    Object? data,
    Options? options,
  }) async {
    return await dio.post(
      endpoint,
      data: data,
      options: options,
    );
  }

  // PATCH
  Future<Response> patch(
    String endpoint, {
    Object? data,
    Options? options,
  }) async {
    return await dio.patch(
      endpoint,
      data: data,
      options: options,
    );
  }

  // DELETE
  Future<Response> delete(
    String endpoint, {
    Options? options,
  }) async {
    return await dio.delete(
      endpoint,
      options: options,
    );
  }
}