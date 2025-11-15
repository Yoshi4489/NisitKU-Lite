import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nisitku_lite/components/appBar/navbar.dart';
import 'package:nisitku_lite/controllers/auth_controller.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  final AuthController _authController = Get.find();
  @override
  Widget build(BuildContext context) {
    final userMap = _authController.user;
    return Scaffold(
      appBar: NavBar(title: "Profile"),
      body: SingleChildScrollView(
        child: Text(userMap.toString()),
      ),
    );
  }
}