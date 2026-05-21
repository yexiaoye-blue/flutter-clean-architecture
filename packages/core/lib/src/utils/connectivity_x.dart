import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:core/core.dart';

/// Add extention on [Connectivity]
extension ConnectivityX on Connectivity {

  /// Check whether the device is connected to the network.
  Future<bool> isConnected() async {
    try {
      final result = await checkConnectivity();
      return !result.contains(ConnectivityResult.none);
    } catch (e, stackTrace) {
      logger.e(
        'Get network status failed',
        error: e,
        stackTrace: stackTrace,
      );
      throw const NetworkException();
    }
  }
}
