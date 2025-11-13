import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nisitku_lite/components/dialog/alert/yes_no_dialog.dart';
import 'package:nisitku_lite/controllers/auth_controller.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  String title;
  final AuthController _authController = Get.put(AuthController());
  NavBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        children: [
          Image.asset(
            'assets/icon/icon.png',
            width: 30,
            height: 30,
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const Divider(
            color: Colors.grey,
            thickness: 1,
          )
        ],
      ),
      actions: [
        // Home
        IconButton(onPressed: () { Get.offAllNamed("/home"); }, icon: const Icon(Icons.home)),
        // Grade
        IconButton(onPressed: () { Get.offAllNamed("/grade"); }, icon: const Icon(Icons.article)),
        // Library
        IconButton(onPressed: () { Get.offAllNamed("/home"); }, icon: const Icon(Icons.local_library)),
        // Account Info
        IconButton(onPressed: () { Get.offAllNamed("/home"); }, icon: const Icon(Icons.account_circle)),
        // University Info
        IconButton(onPressed: () { Get.offAllNamed("/home"); }, icon: const Icon(Icons.info)),
        // Logout
        IconButton(onPressed: () {
          YesNoDialog.show(context, title: "Log out", description: "ต้องออกจากระบบจริงๆหรือไม่", onYes: _authController.logout );
        }, icon: const Icon(Icons.exit_to_app)),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          color: Colors.black,
          height: 1,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
