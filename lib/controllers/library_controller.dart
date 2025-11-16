import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:nisitku_lite/services/auth_service.dart';
import 'package:nisitku_lite/services/library_service.dart';

class LibraryController extends GetxController {
  final FlutterSecureStorage _storage = FlutterSecureStorage();
  final AuthService _authService = AuthService();
  final LibraryService _libraryService = LibraryService();
  final Logger _logger = Logger();

  var errorMessage = ''.obs;
  var libraryBorrowItem = {}.obs;
  var token = ''.obs;
  var id = ''.obs;

  Future<void> getLibraryBorrowItem() async {
    try {
      token.value = await _storage.read(key: "token") ?? "";
      id.value = await _storage.read(key: "student_id") ?? "";

      if (token.isEmpty || id.isNotEmpty) {
        _logger.i("Error coundn't get token: ${token.value}, id: ${id.value}");
        errorMessage("เกิดข้อผิดพลาด กรุณาเข้าสู่ระบบใหม่อีกครั้ง");
        _authService.logout();
      }

      final borrowedItems = await _libraryService.getLibraryBorrowItems(token.value, id.value);

      if (borrowedItems['success']) {
        _logger.i("Borrowed Items: ${borrowedItems}");
        libraryBorrowItem.value = borrowedItems['data'];
      } else {
        _logger.i(borrowedItems['message']);
      }
    } catch(e) {
      _logger.e("Unexpected Error $e");
    }
  }
}