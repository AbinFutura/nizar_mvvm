import 'dart:convert';

import 'package:mvvm_arc/core/constants/storage_keys.dart';
import 'package:mvvm_arc/core/services/secure_storage_service.dart';
import 'package:mvvm_arc/features/auth/model/auth_request_model.dart';
import 'package:mvvm_arc/features/auth/model/signup_response_model.dart';
import 'package:mvvm_arc/features/auth/model/token_model.dart';
import 'package:mvvm_arc/features/auth/services/auth_service.dart';

class AuthRepository {
  final AuthService authService;
  final SecureStorageService secureStorageService;

  AuthRepository(this.authService, this.secureStorageService);

  //signup
  Future<SignupResponseModel> signup(AuthRequestModel request) async {
    return authService.signup(request);
  }

  //login
  Future<TokenModel> login(AuthRequestModel request) async {
    final tokens = await authService.login(request);
    saveTokens(tokens);
    return tokens;
  }

  //save token
  Future<void> saveTokens(TokenModel tokens) async {
    final tokenJson = jsonEncode(tokens.toJson());

    await secureStorageService.write(StorageKeys.authSession, tokenJson);
  }

  Future<TokenModel?> getSaveedTokens() async {
    final tokenJson = await secureStorageService.read(StorageKeys.authSession);

    if (tokenJson == null) {
      return null;
    }

    return TokenModel.fromJson(jsonDecode(tokenJson));
  }

  //refresh
  Future<TokenModel> refreshToken(String refreshToken) async {
    final tokens = await authService.refreshToken(refreshToken);

    await saveTokens(tokens);

    return tokens;
  }

  Future<void> logout(String accessToken) async {
    await authService.logout(accessToken);
    await clearTokens();
  }

  Future<void> clearTokens() async {
    await secureStorageService.delete(StorageKeys.authSession);
  }
}
