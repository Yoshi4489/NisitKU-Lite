import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nisitku_lite/components/appBar/navbar.dart';
import 'package:nisitku_lite/components/schedule/schedule.dart';
import 'package:nisitku_lite/components/text_header.dart';
import 'package:nisitku_lite/controllers/auth_controller.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final AuthController _authController = Get.find();

  @override
  Widget build(BuildContext context) {
    final userMap = _authController.user;

    return Scaffold(
      appBar: NavBar(title: ""),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 80,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildMenuItem(Icons.account_circle, "Profile", "/account"),
                  SizedBox(width: 10,),
                  _buildMenuItem(Icons.location_pin, "Check In", "/check-in"),
                  SizedBox(width: 10,),
                  _buildMenuItem(Icons.article, "Grades", "grade"),
                  SizedBox(width: 10,),
                  _buildMenuItem(Icons.grid_view, "Main Menu", "main-menu"),
                  SizedBox(width: 10,),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const TextHeader(title: "Schedule",),
            Schedule(),
          ],
        ),
      ),
    );
  }

  // helper widget to make items look consistent
  Widget _buildMenuItem(IconData icon, String label, String path) {
    return InkWell(
      onTap: () {
        Get.offNamed(path);
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 80,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 35),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
