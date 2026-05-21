import 'package:core/core.dart';

/// Error Mapper
final class ErrorMapper {

  /// Convert [AppException] to [Failure]
  static Failure fromExceptionToFailure(AppException exception) {
    // switch (exception) {
    // ..
    // }
    return const UnexpectedFailure();
  }
}
