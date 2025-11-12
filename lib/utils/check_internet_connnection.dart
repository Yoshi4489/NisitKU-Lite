import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';

/// Checks if the device is connected to any network (Wi-Fi or mobile).
Future<bool> checkNetworkConnectivity() async {
  final List<ConnectivityResult> connectivityResult =
  await Connectivity().checkConnectivity();

  // If none of the results are ConnectivityResult.none → device is connected
  return !connectivityResult.contains(ConnectivityResult.none);
}

/// Checks if there is a valid internet connection by pinging Google's DNS.
Future<bool> checkInternetConnection() async {
  if (!await checkNetworkConnectivity()) {
    return false;
  }

  try {
    final result = await InternetAddress.lookup('google.com');
    print("Have internet connectivity");
    return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
  } on SocketException {
    print("No connectivity");
    return false;
  }
}
