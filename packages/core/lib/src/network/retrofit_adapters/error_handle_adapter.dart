import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

/// Turns Exception to [AppException]
/// https://github.com/trevorwang/retrofit.dart/#error-handling
class ErrorHandleAdapter<T>
    extends CallAdapter<Future<T>, Future<T>> {
  @override
  Future<T> adapt(Future<T> Function() call) async {
    try {
      return call();
    } on DioException catch (e, stackTrace) {

      logger.e('HTTP Exception', error: e, stackTrace: stackTrace);
      throw DioExceptionMapper.fromDioExceptionToAppException(e);
    } on Exception catch (e, stackTrace) {

      logger.e('Exception', error: e, stackTrace: stackTrace);
      throw const UnknownException();
    } /* catch (e, stackTrace) {
      logger.e('Exception', error: e, stackTrace: stackTrace);
      return ApiResult.error(const UnknownException(), stackTrace);
    } */
  }
}
