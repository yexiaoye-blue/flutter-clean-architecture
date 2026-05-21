import 'dart:async';

import 'package:core/core.dart';
import 'package:dio/dio.dart';

/// Authorization interceptor
class AuthInterceptor extends Interceptor {
  ///
  const AuthInterceptor({
    required TokenManager tokenManager,
    this.whiteList = const ['todos'],
  }) : _tokenManager = tokenManager;

  final TokenManager _tokenManager;

  /// whiteList
  final List<String> whiteList;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    /// 1. Send the request directly
    /// if the requested path is in the white list.
    if (whiteList.any((t) => options.uri.toString().contains(t))) {
      logger.i('Access white list: ${options.uri}');
      return handler.next(options);
    }

    /// 2. Http path not in white list
    final token = _tokenManager.bearerToken;
    if (token != null) {
      options.headers['Authorization'] = token;
    }

    return handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (response.statusCode == 401 &&
        !response.requestOptions.uri.toString().contains('login')) {
      unawaited(unAuthorized());
    }
    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401 &&
        !err.requestOptions.uri.toString().contains('login')) {
      logger.w('redirect to [LoginPage] and remove old token');
      unawaited(unAuthorized());
    }
    return handler.next(err);
  }

  /// remove token and redirect to login page
  Future<void> unAuthorized() async {
    // TODO(yexiaoye): Not supposed to do a redirect here in architecture,
    // but it's usually done here...
    await _tokenManager.removeToken();
    // await _router.pushAndPopUntil(const LoginRoute(), predicate: (_) => true);
    // await _router.replaceAll([const LoginRoute()]);
  }
}
