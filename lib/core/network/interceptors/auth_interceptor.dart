import 'package:dio/dio.dart';
import 'package:mvvm_arc/features/auth/model/token_model.dart';
import 'package:mvvm_arc/features/auth/viemodels/auth_view_model.dart';

import '../../constants/api_endpoints.dart';


class AuthInterceptor extends Interceptor {
  final Dio dio;
  final AuthViewModel authViewModel;

  AuthInterceptor(
    this.dio,
    this.authViewModel,
  );

  static const String _sessionVersionKey = 'sessionVersion';
  static const String _retriedKey = 'retried';

  // BEFORE SENDING REQUEST
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    final apiUri = Uri.parse(ApiEndpoints.notebaseUrl);
    final requestUri = options.uri;

    if (requestUri.scheme != apiUri.scheme ||
        requestUri.host != apiUri.host ||
        requestUri.port != apiUri.port) {
      handler.reject(
        DioException(
          requestOptions: options,
          message: 'Invalid API destination',
        ),
      );
      return;
    }

    final accessToken = authViewModel.tokens?.accessToken;

    if (!authViewModel.isAuthenticated ||
        accessToken == null) {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.cancel,
          message: 'No authenticated session',
        ),
      );
      return;
    }

    final sessionVersion =
        options.extra[_sessionVersionKey];

    if (sessionVersion != null &&
        sessionVersion != authViewModel.sessionVersion) {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.cancel,
          message: 'Authentication session changed',
        ),
      );
      return;
    }

    options.extra[_sessionVersionKey] =
        authViewModel.sessionVersion;

    options.headers['Authorization'] =
        'Bearer $accessToken';

    options.followRedirects = false;

    handler.next(options);
  }

  // AFTER RECEIVING RESPONSE
  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    final sessionVersion =
        response.requestOptions.extra[_sessionVersionKey];

    if (!authViewModel.isAuthenticated ||
        sessionVersion != authViewModel.sessionVersion) {
      handler.reject(
        DioException(
          requestOptions: response.requestOptions,
          type: DioExceptionType.cancel,
          message: 'Authentication session changed',
        ),
      );
      return;
    }

    handler.next(response);
  }

  // WHEN A REQUEST FAILS
  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;

    if (err.response?.statusCode != 401) {
      handler.next(err);
      return;
    }

    if (request.extra[_retriedKey] == true) {
      handler.next(err);
      return;
    }

    final sessionVersion =
        request.extra[_sessionVersionKey];

    if (sessionVersion is! int ||
        sessionVersion != authViewModel.sessionVersion ||
        !authViewModel.isAuthenticated) {
      handler.next(err);
      return;
    }

    final authorization =
        request.headers['Authorization'];

    if (authorization is! String ||
        !authorization.startsWith('Bearer ')) {
      handler.next(err);
      return;
    }

    final failedAccessToken =
        authorization.substring(7);

    TokenModel? tokens;

    try {
      tokens = await authViewModel.refreshSession(
        failedAccessToken: failedAccessToken,
        requestSessionVersion: sessionVersion,
      );
    } catch (e) {
      handler.reject(
        DioException(
          requestOptions: request,
          type: e is DioException
              ? e.type
              : DioExceptionType.unknown,
          message: 'Unable to refresh session',
        ),
      );
      return;
    }

    if (tokens == null) {
      handler.next(err);
      return;
    }

    if (!authViewModel.isAuthenticated ||
        sessionVersion != authViewModel.sessionVersion) {
      handler.reject(
        DioException(
          requestOptions: request,
          type: DioExceptionType.cancel,
          message: 'Authentication session changed',
        ),
      );
      return;
    }

    // RETRY ORIGINAL REQUEST
    try {
      final retryRequest = request.copyWith(
        headers: {
          ...request.headers,
          'Authorization': 'Bearer ${tokens.accessToken}',
        },
        extra: {
          ...request.extra,
          _retriedKey: true,
        },
      );

      final response = await dio.fetch(retryRequest);

      handler.resolve(response);
    } on DioException catch (e) {
      handler.reject(e);
    } catch (e) {
      handler.reject(
        DioException(
          requestOptions: request,
          message: 'Unable to retry request',
        ),
      );
    }
  }
}