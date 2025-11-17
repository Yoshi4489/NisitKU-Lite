import 'dart:typed_data';
import 'package:flutter/cupertino.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:logger/logger.dart';
import 'package:http/http.dart' as http;

final _hive = Hive.box("user_box");
final Logger _logger = Logger();

Future<void> saveImageOffline(String url, String key) async {
  try {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200 && response.bodyBytes != null) {
      await _hive.put(key, response.bodyBytes);
      _logger.i("Image saved successfully: $key");
    } else {
      _logger.w("Failed to save image $key from $url. Status code: ${response.statusCode}");
    }
  } catch (e) {
    _logger.e("Error fetching image $key from $url: $e");
  }
}

Image loadImageOfflineSync(String key) {
  final bytes = _hive.get(key) as Uint8List?;
  if (bytes != null) {
    _logger.i("Successfully using image offline: $key");
    return Image.memory(bytes, fit: BoxFit.cover);
  }
  _logger.i("Error using image offline: $key");
  return Image.asset("assets/images/blank.png");
}

void saveItemOffline(String key, dynamic value) async {
  try {
    await _hive.put(key, value);
    _logger.i("Successfully save $key to offline storage");
  } catch (e) {
    _logger.e("Error saving $key offline error: $e");
  }
}

dynamic loadItemOffline(String key, {dynamic defaultValue}) {
  final item = _hive.get(key);

  if (item == null) {
    return defaultValue;
  }

  return item;
}