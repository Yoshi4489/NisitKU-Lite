import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:nisitku_lite/services/auth_service.dart';
import 'package:nisitku_lite/services/library_service.dart';

class LibraryController extends GetxController {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  final AuthService _authService = AuthService();
  final LibraryService _libraryService = LibraryService();
  final Logger _logger = Logger();

  var errorMessage = ''.obs;
  var libraryBorrowItems = {}.obs;
  var libraryOverDueItems = {}.obs;
  var libraryHistoryItems = {}.obs;
  var token = ''.obs;
  var id = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getLibraryBorrowItems();
    getLibraryOverDueItems();
    getLibraryHistoryItems();
  }

  Future<void> getLibraryBorrowItems() async {
    try {
      token.value = await _storage.read(key: "token") ?? "";
      id.value = await _storage.read(key: "student_id") ?? "";

      if (token.isEmpty || id.isEmpty) {
        _logger.i("Error coundn't get token: ${token.value}, id: ${id.value}");
        errorMessage("เกิดข้อผิดพลาด กรุณาเข้าสู่ระบบใหม่อีกครั้ง");
        _authService.logout();
      }

      final borrowedItems = await _libraryService.getLibraryBorrowItems(token.value, id.value);

      if (borrowedItems['success']) {
        _logger.i("Borrowed Items: $borrowedItems");
        libraryBorrowItems.value = borrowedItems['data'];
      } else {
        _logger.i(borrowedItems['message']);
        errorMessage.value = borrowedItems['message'];
      }
    } catch(e) {
      _logger.e("Unexpected Error $e");
    }
  }

  Future<void> getLibraryOverDueItems() async {
    try {
      token.value = await _storage.read(key: "token") ?? "";
      id.value = await _storage.read(key: "student_id") ?? "";

      if (token.isEmpty || id.isEmpty) {
        _logger.i("Error coundn't get token: ${token.value}, id: ${id.value}");
        errorMessage("เกิดข้อผิดพลาด กรุณาเข้าสู่ระบบใหม่อีกครั้ง");
        _authService.logout();
      }

      final overDueItems = await _libraryService.getLibraryOverDueItems(token.value, id.value);

      if (overDueItems['success']) {
        _logger.i("Over Due Items: $overDueItems");
        libraryOverDueItems.value = overDueItems['data'];
      } else {
        _logger.i(overDueItems['message']);
        errorMessage.value = overDueItems['message'];
      }

    } catch (e) {
      _logger.e("Unexpected Erorr $e");
    }
  }

  Future<void> getLibraryHistoryItems() async{
    try {
      token.value = await _storage.read(key: "token") ?? "";
      id.value = await _storage.read(key: "student_id") ?? "";

      if (token.isEmpty || id.isEmpty) {
        _logger.i("Error coundn't get token: ${token.value}, id: ${id.value}");
        errorMessage("เกิดข้อผิดพลาด กรุณาเข้าสู่ระบบใหม่อีกครั้ง");
        _authService.logout();
      }

      final historyItems = await _libraryService.getLibraryHistoryItems(token.value, id.value);

      if (historyItems['success']) {
        libraryHistoryItems.value = historyItems['data'];
        _logger.i("History Items: ${historyItems['data']}");
      } else {
        _logger.i(historyItems['message']);
        errorMessage.value = historyItems['message'];
      }
    } catch(e) {
      _logger.e("Unexpected Error $e");
    }
  }
}
