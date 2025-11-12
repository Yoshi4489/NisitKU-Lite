import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nisitku_lite/components/appBar/navbar.dart';
import 'package:nisitku_lite/controllers/auth_controller.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final AuthController _authController = Get.find();

  @override
  Widget build(BuildContext context) {
    final userMap = _authController.user;
    final Map<String, dynamic> studentFields = {
      "ชื่อจริง": "name_th",
      "สาขา":"major_th",
      "คณะ":"faculty_th",
      "วิทยาเขต": "campus_th",
      "ระดับการศึกาา": "level_th",
      "อาจารย์ที่ปรึกษา": "advname_th",
      "อีเมลอาจารย์ที่ปรึกษา":"adv_email"
    };

    return Scaffold(
      appBar: NavBar(title: ""),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Banner"),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left Column: Images
                        Column(
                          children: [
                            if (_authController.user['img_profile'] != null)
                              Image.network(
                                _authController.user['img_profile'],
                                width: 150,
                                height: 200,
                                fit: BoxFit.fill,
                              ),
                            const SizedBox(height: 16),
                            if (_authController.user['img_barcode'] != null)
                              Image.network(
                                _authController.user['img_barcode'],
                                width: 150,
                                height: 70,
                                fit: BoxFit.fitWidth,
                              ),
                          ],
                        ),
                
                        const SizedBox(width: 20), // Space between images and text
                
                        // Right Column: Student Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: userMap.entries
                                .where((entry) => studentFields.containsValue(entry.key))
                                .map((entry) {
                              // Find the friendly key (e.g., "ชื่อจริง") for this entry
                              final friendlyKey = studentFields.entries
                                  .firstWhere((e) => e.value == entry.key)
                                  .key;
                
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                child: Text(
                                  "$friendlyKey: ${entry.value}",
                                  style: const TextStyle(fontSize: 16),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
