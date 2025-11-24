import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nisitku_lite/components/appBar/navbar.dart';
import 'package:nisitku_lite/components/text_header.dart';
import 'package:nisitku_lite/controllers/student_controller.dart';
import 'package:get/get.dart';
import 'package:nisitku_lite/utils/getAcademicYear.dart';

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
      appBar: NavBar(title: "Grades"),
      body: isConnected.value
          ? SingleChildScrollView(
              padding: const EdgeInsets.all(16),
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
                      title: "Grades",
                      description: "ผลการเรียน",
                    ),
                    const SizedBox(height: 20,),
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
                            title: Text("ปี ${getAcademicYear(index)} เทอม ${grade['semester']} ปีการศึกษา ${grade['year']}"),
                              children: [
                                ...List.generate(courses.length, (courseIndex) {
                                  final course = courses[courseIndex];
                                  return Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // ... inside the List.generate for courses ...
                                        Row(
                                          // Align items to the start vertically for better multi-line readability
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            // 1. Course ID and Name (60% width)
                                            Expanded(
                                              flex: 6, // 6 out of 10 total flex points
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    course['course_id'],
                                                    style: const TextStyle(fontWeight: FontWeight.bold),
                                                  ),
                                                  Text(
                                                    course['course_name'],
                                                    maxLines: 2,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            // Spacer for separation
                                            const SizedBox(width: 8),

                                            // 2. Credit (20% width)
                                            Expanded(
                                              flex: 2, // 2 out of 10 total flex points
                                              child: Text(
                                                "${course['credit']}",
                                                textAlign: TextAlign.center, // Center the credit value
                                              ),
                                            ),

                                            // 3. Grade (20% width)
                                            Expanded(
                                              flex: 2,
                                              child: Text(
                                                course['grade'],
                                                textAlign: TextAlign.center, // Center the grade value
                                              ),
                                            ),
                                          ],
                                        )
// ...
                                      ],
                                    ),
                                  );
                                }),
                                const SizedBox(height: 10,),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text('ผลการเรียนเฉลี่ย (sem G.P.A): '),
                                      Text(grade['sm_gpa'].toString())
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10,),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text('ผลการเรียนเฉลี่ยสะสม (cum G.P.A): '),
                                      Text(grade['cum_gpa'].toString())
                                    ],
                                  ),
                                )
                              ]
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
