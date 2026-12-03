import 'package:dio/dio.dart';
import 'package:mvvm_arc/core/constants/api_endpoints.dart';

class DioClient {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
      headers: {'Accept': 'application/json'},
    ),
  );

  Future<Response> get(String endpoint) async {
    return await dio.get(endpoint);
  }
}
