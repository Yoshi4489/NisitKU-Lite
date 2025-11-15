import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nisitku_lite/config/api_config.dart';

class StudentService extends GetxService {
  final GetHttpClient _httpClient = GetHttpClient();
  final _hive = Hive.box("user_box");

  Future<Map<String, dynamic>> getClassSchedule(String token, dynamic id) async{
    try {
      final response = await _httpClient.post(
        ApiConfig.controllerUrl,
        body: {
          "action": "cs_time",
          "id": id,
          "token": token
        }
      );

      if (response.body[0]['status'] == "true") {
        return { "success": true, "data": response.body[0] };
      } else {
        return { "success": false, "message": "ไม่สามารถโหลดตารางสอนได้ในขณะนี้ กรุณาลองใหม่อีกครั้งในภายหลัง" };
      }
    } catch(e) {
      return { "success": false, "message": "เกิดข้อผิดพลาดไม่ทราบสาเหตุ กรุณาลองใหม่อีกครั้งในภายหลัง" };
    }
  }
}