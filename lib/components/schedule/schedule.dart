import 'package:flutter/material.dart';
import 'package:nisitku_lite/components/text_header.dart';
import 'package:nisitku_lite/controllers/student_controller.dart';
import 'package:get/get.dart';

class Schedule extends StatelessWidget {
  final controller = Get.find<StudentController>();

  Schedule({super.key});

  @override
  Widget build(BuildContext context) {
    final classSchedule = controller.classSchedule;

    return Obx(() {
      if (classSchedule.isEmpty ||
          classSchedule['cstime'] == null ||
          classSchedule['cstime'] is! List) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextHeader(
            title: "ตารางสอน",
            description:
            "${classSchedule['semester']} ${classSchedule['academic_year']}",
          ),

          const SizedBox(height: 20),

          // LOOP DAYS
          ...List.generate(classSchedule['cstime'].length, (index) {
            final daySchedule = classSchedule['cstime'][index];

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextHeader(title: daySchedule['day']),

                // LOOP COURSES IN THIS DAY
                ...List.generate(daySchedule['courses'].length, (courseIndex) {
                  final course = daySchedule['courses'][courseIndex];

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(course['time'],),
                            const SizedBox(width: 10),
                            const VerticalDivider(
                              width: 20,
                              thickness: 2,
                              color: Colors.grey,
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("${course['course_id']} ${course['section']}"),
                                Text(course['course_name']),
                                Text("ห้อง : ${course['room']}"),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const Divider(
                        height: 20,
                        thickness: 1,
                        color: Colors.grey,
                      )
                    ],
                  );
                })
              ],
            );
          })
        ],
      );
    });
  }
}
