import 'package:logger/logger.dart';

/// Global log
final logger = LogUtil();

/// Log util
class LogUtil {
  ///
  factory LogUtil() => _instance;

  LogUtil._internal() {
    _logger = Logger();
  }
  static final LogUtil _instance = LogUtil._internal();
  late final Logger _logger;

  /// [Logger] instance
  // Logger get logger => _logger;

  /// Trace 级别 - 用于极其详尽的信息
  void t(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _logger.t(message, time: time, error: error, stackTrace: stackTrace);
  }

  /// Debug 级别 - 用于开发调试
  void d(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _logger.d(message, time: time, error: error, stackTrace: stackTrace);
  }

  /// Info 级别 - 重要业务节点
  void i(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _logger.i(message, time: time, error: error, stackTrace: stackTrace);
  }

  /// Warning 级别 - 预期外的非阻断性错误
  void w(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _logger.w(message, time: time, error: error, stackTrace: stackTrace);
  }

  /// Error 级别 - 程序异常或业务重大失败
  void e(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _logger.e(message, time: time, error: error, stackTrace: stackTrace);
  }

  /// Fatal 级别 - 导致应用无法继续运行的错误
  void f(
    dynamic message, {
    DateTime? time,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _logger.f(message, time: time, error: error, stackTrace: stackTrace);
  }

  // see https://github.com/KRTirtho/spotube/blob/master/lib/services/logger/logger.dart
  // Future<File> getLogsFile();
  // Future<void> reportError();
}
