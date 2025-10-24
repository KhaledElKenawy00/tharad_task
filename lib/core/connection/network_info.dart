import 'package:data_connection_checker_tv/data_connection_checker.dart';

abstract class NetworkInfo {
  // !! تصليح: شيلنا علامة الاستفهام (?)
  Future<bool> get isConnected;
}

class NetworkInfoImpl implements NetworkInfo {
  final DataConnectionChecker connectionChecker;

  NetworkInfoImpl(this.connectionChecker);

  @override
  Future<bool> get isConnected => connectionChecker.hasConnection;
}
