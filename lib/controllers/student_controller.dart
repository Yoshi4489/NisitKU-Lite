import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:nisitku_lite/services/auth_service.dart';
import 'package:nisitku_lite/services/student_service.dart';

class StudentController extends GetxController {
  var token = ''.obs;
  var id = ''.obs;
  var errorMessage = ''.obs;
  var classSchedule = {}.obs;
  var gradesList = [].obs;

  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  final StudentService _studentService = StudentService();
  final AuthService _authService = AuthService();
  final Logger _logger = Logger();

  @override
  void onInit() {
    super.onInit();
    getClassSchedule();
  }

  Future<void> getClassSchedule() async{
    try {
      token.value = await _storage.read(key: 'token') ?? '';
      id.value = await _storage.read(key: "student_id") ?? '';

      if (token.isEmpty || id.isEmpty) {
        _logger.i("Error couldn't get token:${token.value}, id:${id.value}");
        errorMessage("เกิดข้อผิลพลาด กรุณาเข้าสู่ระบบใหม่อีกครั้ง");
        _authService.logout();
      }

      final schedule = await _studentService.getClassSchedule(token.value, id.value);

      if (schedule['success']) {
        _logger.i("Class Schedule: ${schedule['data']}");
        classSchedule.value = schedule['data'];
      } else {
        _logger.i(schedule['message']);
      }

    } catch (e) {
      _logger.e("Unexpected Error: $e");
    }
  }

  Future<void> getStudentGrade() async{
    try {
      token.value = await _storage.read(key: "token") ?? '';
      id.value = await _storage.read(key: "student_id") ?? '';

      if (token.isEmpty || id.isEmpty) {
        _logger.i("Error couldn't get token:${token.value}, id:${id.value}");
        errorMessage("เกิดข้อผิลพลาด กรุณาเข้าสู่ระบบใหม่อีกครั้ง");
        _authService.logout();
      }

      final grades = await _studentService.getStudentGrade(token.value, id.value);

      if (grades['success']) {
        _logger.i("Grades: ${grades['data']}");
        gradesList.value = grades['data'];
      } else {
        _logger.i(grades['message']);
      }
    } catch(e) {
      _logger.e("Unexpected Error $e");
    }
  }
}
