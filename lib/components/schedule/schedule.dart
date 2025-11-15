import 'package:flutter/material.dart';
import 'package:nisitku_lite/components/text_header.dart';
import 'package:nisitku_lite/controllers/student_controller.dart';
import 'package:get/get.dart';

class Schedule extends StatelessWidget {
  final controller = Get.find<StudentController>();

  Schedule({super.key});
  // semister
  // status
  // academic_year
  // color_day
  // cstime[{ day: "", course[{time, course_id,course_name,section}}]

  @override
  Widget build(BuildContext context) {
    final classSchedule = controller.classSchedule;
    return Obx(() {
      return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextHeader(
            title: "ตารางสอน",
            description: "${classSchedule['semester'].toString()} ${classSchedule['academic_year'].toString()}",
          ),
          SizedBox(height: 20,),
          ...List.generate(classSchedule['cstime'].length, (index) {
            final schedule = classSchedule['cstime'];
            print(schedule);
            return Container(
              child: Column(
                children: [
                  TextHeader(title: schedule[index]['day'].toString()),
                  ...List.generate(schedule[index]['courses'].length, (courseIndex) {
                    final course = schedule[index]['courses'];
                    return Text(course.toString());
                  })
                ],
              ),
            );
          })
        ],
      );
    });
  }
}
