import 'package:get/get.dart';
import 'package:nisitku_lite/config/api_config.dart';

class LibraryService extends GetxService {
  final GetHttpClient _httpClient = GetHttpClient();

  Future<Map<String, dynamic>> getLibraryBorrowItems(String token, String id) async{
    try {
      final response = await _httpClient.post(
          ApiConfig.libraryUrl,
          body: {
            "action": "borrow",
            "app": "NisitKU",
            "id": id,
            "token": token
          }
      );

      if (response.body['status'] == "true") {
        return { "success": true, "data": response.body['data'], "contact": response.body['libContact'] };
      } else {
        return { "success": false, "message": "เกิดข้อผิดพลาด ไม่สามารถดึงข้อมูลได้ในขณะนี้" };
      }
    } catch(e) {
      print(e);
      return { "success": false, "message": "ไม่สามารถเชื่อมต่อกับเซิร์ฟเวอร์ได้ โปรดลองอีกครั้ง" };
    }
  }

  Future<Map<String, dynamic>> getLibraryOverDueItems(String token, String id) async{
    try {
      final response = await _httpClient.post(
        ApiConfig.libraryUrl,
        body: {
          "action": "overdue",
          "app": "NisitKU",
          "id": id,
          "token": token
        }
      );

      if (response.body['status'] == "true") {
        return { "success": true, "data": response.body['data'], "contact": response.body['libContact'] };
      } else {
        return { "success": false, "message": "เกิดข้อผิดพลาด ไม่สามารถดึงข้อมูลได้ในขณะนี้" };
      }
    } catch(e) {
      print(e);
      return { "success": false, "message": "ไม่สามารถเชื่อมต่อกับเซิร์ฟเวอร์ได้ โปรดลองอีกครั้ง" };
    }
  }

  Future<Map<String, dynamic>> getLibraryHistoryItems(String token, String id) async {
    try {
      final response = await _httpClient.post(
        ApiConfig.libraryUrl,
        body: {
          "app": "NisitKU",
          "action": "readinglog",
          "id": id,
          "token": token
        },
      );

      if (response.body['status'] == "true") {
        return { "success": true, "data": response.body['data'], "contact": response.body['libContact'] };
      } else {
        return { "success": false, "message": "เกิดข้อผิดพลาด ไม่สามารถดึงข้อมูลได้ในขณะนี้" };
      }
    } catch(e) {
      print(e);
      return { "success": false, "message": "ไม่สามารถเชื่อมต่อกับเซิร์ฟเวอร์ได้ โปรดลองอีกครั้ง" };
    }
  }
}