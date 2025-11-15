import 'package:flutter/material.dart';
import 'package:nisitku_lite/controllers/student_controller.dart';
import 'package:get/get.dart';

class Schedule extends StatelessWidget {
  final controller = Get.find<StudentController>();

  Schedule({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Text(controller.classSchedule.toString());
    });
  }
}
