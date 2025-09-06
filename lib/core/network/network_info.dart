import 'package:connectivity_plus/connectivity_plus.dart';

abstract class NetworkInfo {
  Stream<ConnectivityResult> get onConnectivityChanged;

  Future<bool> get isConnected;

  bool isConnectedFromConnectivityResult(List<ConnectivityResult> result);
}

class NetworkInfoImpl implements NetworkInfo {
  final Connectivity connectivity;

  NetworkInfoImpl(this.connectivity);

  @override
  Stream<ConnectivityResult> get onConnectivityChanged =>
      connectivity.onConnectivityChanged.asyncExpand(
          (List<ConnectivityResult> results) => Stream.fromIterable(results));

  @override
  Future<bool> get isConnected async {
    List<ConnectivityResult> result = await connectivity.checkConnectivity();
    return isConnectedFromConnectivityResult(result);
  }

  @override
  bool isConnectedFromConnectivityResult(List<ConnectivityResult> result) =>
      result.contains(ConnectivityResult.ethernet) ||
      result.contains(ConnectivityResult.mobile) ||
      result.contains(ConnectivityResult.wifi);
}
