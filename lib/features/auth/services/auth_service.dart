import 'package:dio/dio.dart';
import 'package:mvvm_arc/features/auth/model/auth_request_model.dart';
import 'package:mvvm_arc/features/auth/model/signup_response_model.dart';
import 'package:mvvm_arc/features/auth/model/token_model.dart';

import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/dio_client.dart';



class AuthService {
  final DioClient dioClient;

  AuthService(this.dioClient);

  // signup
  Future<SignupResponseModel> signup(
    AuthRequestModel request,
  ) async {
    final response = await dioClient.post(
      ApiEndpoints.signup,
      data: request.toJson(),
    );

    return SignupResponseModel.fromJson(response.data);
  }

  // login
  Future<TokenModel> login(
    AuthRequestModel request,
  ) async {
    final response = await dioClient.post(
      ApiEndpoints.login,
      data: request.toJson(),
    );

    return TokenModel.fromJson(response.data);
  }

  // refresh
  Future<TokenModel> refreshToken(
    String refreshToken,
  ) async {
    final response = await dioClient.post(
      ApiEndpoints.refresh,
      data: {
        'refresh_token': refreshToken,
      },
    );

    return TokenModel.fromJson(response.data);
  }

  // logout
  Future<void> logout(String accessToken) async {
    await dioClient.post(
      ApiEndpoints.logout,
      options: Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
        },
      ),
    );
  }
}