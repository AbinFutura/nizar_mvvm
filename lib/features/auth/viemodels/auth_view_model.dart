import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:mvvm_arc/features/auth/model/auth_request_model.dart';
import 'package:mvvm_arc/features/auth/model/token_model.dart';
import 'package:mvvm_arc/features/auth/repositories/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository repository;

  AuthViewModel(this.repository) {
    restoreSession();
  }

  bool isLoading = false;
  bool isAuthenticated = false;
  bool isRestoring = true;
  bool restoreFailed = false;

  String? error;
  TokenModel? tokens;

  int sessionVersion = 0;

  bool _isLoggingOut = false;
  Future<TokenModel?>? _refreshFuture;

  //signup
  Future<bool> signup(AuthRequestModel request) async {
    if (isLoading || isAuthenticated) return false;

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      await repository.signup(request);
      return true;
    } on DioException catch (e) {
      error = e.response?.statusCode == 409
          ? "Email already registered"
          : "unable to create account";

      return false;
    } catch (e) {
      error = "Unable to create account";
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  //login
  Future<bool> login(AuthRequestModel request) async {
    if (isLoading || isAuthenticated) return false;

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      tokens = await repository.login(request);
      isAuthenticated = true;
      sessionVersion++;
      return true;
    } on DioException catch (e) {
      error = e.response?.statusCode == 401
          ? "Invalid email or password"
          : "Unable to login";
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        debugPrint("Login error: $e");
        debugPrintStack(stackTrace: stackTrace);
      }
      error = "unable to login";
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  //restore
  Future<void> restoreSession() async {
    if (isLoading || isAuthenticated) return;

    isRestoring = true;
    isLoading = true;
    restoreFailed = false;
    error = null;

    notifyListeners();

    try {
      tokens = await repository.getSaveedTokens();

      if (tokens != null) {
        final newTokens = await refreshSession();

        if (newTokens != null) {
          isAuthenticated = true;
          sessionVersion++;
        }
      }
    } catch (e) {
      restoreFailed = true;
      error = "Unabel to restore session,, Please try again";
    } finally {
      isRestoring = false;
      isLoading = false;
      notifyListeners();
    }
  }

  Future<TokenModel?> refreshSession({
    String? failedAccessToken,
    int? requestSessionVersion,
  }) async {
    if (tokens == null || _isLoggingOut) return null;

    if (requestSessionVersion != null &&
        requestSessionVersion != sessionVersion) {
      return null;
    }

    if (_refreshFuture != null) {
      return await _refreshFuture!;
    }

    if (failedAccessToken != null && failedAccessToken != tokens!.accessToken) {
      return tokens;
    }

    _refreshFuture = _refreshToken();

    try {
      return await _refreshFuture!;
    } finally {
      _refreshFuture = null;
    }
  }

  Future<TokenModel?> _refreshToken() async {
    try {
      tokens = await repository.refreshToken(tokens!.refreshToken);
      notifyListeners();
      return tokens;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await repository.clearTokens();
        tokens = null;
        isAuthenticated = false;
        sessionVersion++;
        notifyListeners();
        return null;
      }
      rethrow;
    }
  }

  //logout
  Future<bool> logout() async {
    if (isLoading || !isAuthenticated) return false;

    isLoading = true;
    _isLoggingOut = true;

    error = null;
    notifyListeners();

    try {
      if (_refreshFuture != null) {
        await _refreshFuture;
      }
      if (tokens == null) return true;
      try {
        await repository.logout(tokens!.accessToken);
      } on DioException catch (e) {
        if (e.response?.statusCode != 401) {
          rethrow;
        }
        final newTokens = await _refreshToken();
        if (newTokens == null) return true;
        await repository.logout(newTokens.accessToken);
      }
      tokens = null;
      isAuthenticated = false;
      sessionVersion++;
      return true;
    } catch (e) {

      
      error = "Logout failed";
      return false;
    } finally {
      isLoading = false;
      _isLoggingOut = false;
      notifyListeners();
    }
  }
}
