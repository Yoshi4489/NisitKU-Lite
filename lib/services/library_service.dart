import 'package:get/get.dart';
import 'package:nisitku_lite/config/api_config.dart';

class LibraryService extends GetxService {
  final GetHttpClient _httpClient = GetHttpClient();

  Future<Map<String, dynamic>> getLibraryBorrowItems(String token, String id) async{
    try {
      final response = await _httpClient.post(
          '${ApiConfig.libraryUrl}kulib.php',
          body: {
            "action": "borrow",
            "app": "NisitKU",
            "id": id,
            "token": token
          }
      );

      if (response.body[0]['status']) {
        return { "success": true, "data": response.body[0], };
      } else {
        return { "success": false, "message": "เกิดข้อผิดพลาด ไม่สามารถดึงข้อมูลได้ในขณะนี้" };
      }
    } catch(e) {
      return { "success": false, "message": "เกิดข้อผิดพลาด ไม่สามารถดึงข้อมูลได้ในขณะนี้" };
    }
  }

  Future<Map<String, dynamic>> getLibraryOverDueItems(String token, String id) async{
    try {
      final response = await _httpClient.post(
        "${ApiConfig.libraryUrl}kulib.php",
        body: {
          "action": "overdue",
          "app": "NisitKU",
          "id": id,
          "token": token
        }
      );

      if (response.body[0]['status']) {
        return { "success": true, "data": response.body[0] };
      } else {
        return { "success": false, "message": "เกิดข้อผิดพลาด ไม่สามารถดึงข้อมูลได้ในขณะนี้" };
      }
    } catch(e) {
      return { "success": false, "message": "เกิดข้อผิดพลาด ไม่สามารถดึงข้อมูลได้ในขณะนี้" };
    }
  }
}