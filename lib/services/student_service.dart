import 'package:get/get.dart';
import 'package:nisitku_lite/config/api_config.dart';
import 'package:nisitku_lite/utils/check_internet_connnection.dart';
import 'package:nisitku_lite/utils/offline_save_service.dart';

class StudentService extends GetxService {
  final GetHttpClient _httpClient = GetHttpClient();

  Future<Map<String, dynamic>> getClassSchedule(String token, dynamic id) async{
    try {
      if (!await checkNetworkConnectivity()) {
        return { "success": true, "data": loadItemOffline("schedule", defaultValue: {})};
      }

      final response = await _httpClient.post(
        ApiConfig.controllerUrl,
        body: {
          "action": "cs_time",
          "id": id,
          "token": token
        }
      );

      if (response.body[0]['status'] == "true") {
        saveItemOffline("schedule", response.body[0]);
        return { "success": true, "data": response.body[0] };
      } else {
        return { "success": false, "message": "ไม่สามารถโหลดตารางสอนได้ในขณะนี้ กรุณาลองใหม่อีกครั้งในภายหลัง" };
      }
    } catch(e) {
      return { "success": false, "message": "เกิดข้อผิดพลาดไม่ทราบสาเหตุ กรุณาลองใหม่อีกครั้งในภายหลัง" };
    }
  }

  Future<Map<String, dynamic>> getStudentGrade(String token, String id) async{
    try {
      final response = await _httpClient.post(
        ApiConfig.controllerUrl,
        body: {
          "action" : "grade",
          "id": id,
          "token": token,
        }
      );

      if (response.body[0]['status'] == "true") {
        return { "success": true, "data": response.body[0]['grade'] };
      } else {
        return { 'success': false, 'message': 'ไม่สามารถโหลดตารางสอนได้ในขณะนี้ กรุณาลองใหม่อีกครั้งในภายหลัง' };
      }
    } catch(e) {
      return { "success": false, "message": "เกิดข้อผิดพลาดไม่ทราบสาเหตุ กรุณาลองใหม่อีกครั้งในภายหลัง" };
    }
  }
}