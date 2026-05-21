import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';

/// Adding the default configuration of http client based on [Dio]
/// It has already add [RetryInterceptor], and you add your custom [Interceptor]
/// by default constructor or [addInterceptor] method.
class BaseHttpClient {
  /// Create BaseHttpClient instance
  ///
  /// -[baseUrl]: the base url like `https://dummyjson.com`
  /// -[interceptors]: the default dio interceptors while add
  ///  when this instance initialized.
  ///
  /// return the [BaseHttpClient] instance
  BaseHttpClient({required String baseUrl, List<Interceptor>? interceptors}) {
    _dio.options.baseUrl = baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(minutes: 5);
    _dio.options.headers['Accept'] = 'application/json';
    _dio.options.headers['Content-Type'] = 'application/json';
    _dio.options.headers['Platform'] = 'Mobile';
    _dio.options.validateStatus = (status) => status! < 500;

    /// Retry interceptor
    _dio.interceptors.add(
      RetryInterceptor(
        dio: _dio,
        retries: 3, // retry count (optional)
        retryDelays: const [
          // set delays between retries (optional)
          Duration(seconds: 1), // wait 1 sec before first retry
          Duration(seconds: 2), // wait 2 sec before second retry
          Duration(seconds: 3), // wait 3 sec before third retry
        ],
      ),
    );

    if (interceptors != null && interceptors.isNotEmpty) {
      _dio.interceptors.addAll(interceptors);
    }

    logger.d('Current DIO interceptors: ${_dio.interceptors}');
  }
  final Dio _dio = Dio();

  /// The [Dio] instance after configuration
  Dio get dio => _dio;

  /// Add custom interceptor
  void addInterceptor(Interceptor interceptor) {
    _dio.interceptors.add(interceptor);
    logger.d('Current DIO interceptors: ${_dio.interceptors}');
  }
}
