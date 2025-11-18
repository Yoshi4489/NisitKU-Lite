import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nisitku_lite/components/appBar/navbar.dart';
import 'package:nisitku_lite/components/text_header.dart';
import 'package:nisitku_lite/controllers/student_controller.dart';
import 'package:get/get.dart';

class GradeScreen extends StatefulWidget {
  const GradeScreen({super.key});

  @override
  State<StatefulWidget> createState() => _GradeScreen();
}

class _GradeScreen extends State<GradeScreen> {
  final StudentController _studentController = Get.find();
  final isConnected = true.obs;

  @override
  void initState() {
    super.initState();
    _studentController.getStudentGrade();
  }

  @override
  Widget build(BuildContext context) {
    final grades = _studentController.gradesList;
    return Scaffold(
      appBar: NavBar(title: "G R A D E S"),
      body: isConnected.value
          ? SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Obx(() {
                if (grades.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TextHeader(
                      title: "Grade",
                      description: "ผลการเรียน",
                    ),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("ผลการเรียนเฉลี่ยสะสม"),
                                    Text("Cumulative Grade Point Average")
                                  ],
                                ),
                                Text(grades[grades.length - 1]['cum_gpa'])
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    Column(
                      children: List.generate(grades.length, (index) {
                        final grade = grades[index];
                        final courses = grades[index]['courses'];
                        return Card(
                          child: ExpansionTile(
                            title: Text("${index} ${grade['year']} ${grade['semester']}"),
                              children: List.generate(courses.length, (courseIndex) {
                                final course = courses[courseIndex];
                                return Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        course['course_id'],
                                        style: const TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              course['course_name'],
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Text("${course['credit']}"),
                                          const SizedBox(width: 16),
                                          Text(course['grade']),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              })
                          ),
                        );
                      }),
                    )
                  ],
                );
              }))
          : Text("No internet connection"),
    );
  }
}
