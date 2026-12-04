import 'package:dio/dio.dart';

import '../constants/api_endpoints.dart';

class DioClient {
  final Dio dio;

  DioClient({
    String baseUrl = ApiEndpoints.baseUrl,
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

  Future<Response> get(String endpoint) async {
    return await dio.get(endpoint);
  }

  Future<Response> post(
    String endpoint, {
    Object? data,
  }) async {
    return await dio.post(
      endpoint,
      data: data,
    );
  }

  Future<Response> patch(
    String endpoint, {
    Object? data,
  }) async {
    return await dio.patch(
      endpoint,
      data: data,
    );
  }

  Future<Response> delete(String endpoint) async {
    return await dio.delete(endpoint);
  }
}