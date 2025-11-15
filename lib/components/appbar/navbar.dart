import 'package:flutter/material.dart';
import 'package:nisitku_lite/components/appbar/drawer/app_menu.dart';
import 'package:nisitku_lite/utils/offline_image_service.dart';
import 'package:nisitku_lite/utils/check_internet_connnection.dart';
import 'package:nisitku_lite/controllers/auth_controller.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  String title;
  NavBar({super.key, required this.title});

  final isConnected = true.obs;
  final AuthController _authController = Get.find();
  final _hive = Hive.box('user_box');

  void checkConnection() async{
    bool status = await checkNetworkConnectivity();
    isConnected.value = status;
  }

  @override
  Widget build(BuildContext context) {
    final userMap = _authController.user;
    return AppBar(
      title: Text(
        title,
        style: const TextStyle(fontSize: 20, color: Colors.white),
      ) ,
      leading: Padding(
        padding: const EdgeInsets.all(8),
        child: Image.asset(
          'assets/icon/icon.png',
          width: 40,
          height: 40,
        ),
      ),
      actions: [
        SizedBox(
          width: 40,
          height: 40,
          child: ClipOval(
            child: !isConnected.value
                ? Image.network(
              userMap['img_profile'],
              fit: BoxFit.cover,
            )
                : loadImageOfflineSync('img_profile'),
          ),
        ),
        const SizedBox(width: 10,),
        if (!isConnected.value)
          Text(_hive.get("user")['firstname_en'], style: const TextStyle(fontSize: 20, color: Colors.white),)
        else
          Text(userMap['firstname_en'], style: const TextStyle(fontSize: 20, color: Colors.white),),
        AppMenu(
            menuList: [
              PopupMenuItem(child: ListTile(
                onTap: () {
                  Get.offNamed("/home");
                },
                leading: const Icon(Icons.home),
                title: const Text("Home"),
              )),
              PopupMenuItem(child: ListTile(
                onTap: () {
                  Get.offNamed("/grade");
                },
                leading: const Icon(Icons.article),
                title: const Text("Grades"),
              )),
              PopupMenuItem(child: ListTile(
                onTap: () {
                  Get.offNamed("/profile");
                },
                leading: const Icon(Icons.account_circle),
                title: const Text("Profile"),
              )),
              PopupMenuItem(child: ListTile(
                onTap: () {
                  Get.offNamed("/checkin");
                },
                leading: const Icon(Icons.location_pin),
                title: const Text("Check in"),
              )),
              PopupMenuItem(child: ListTile(
                onTap: () {
                  Navigator.pop(context);
                },
                leading: const Icon(Icons.exit_to_app),
                title: const Text("Logout"),
              )),
              PopupMenuItem(child: ListTile(
                onTap: () {
                  _authController.logout();
                },
                leading: const Icon(Icons.cancel),
                title: const Text("Close"),
              ))
            ]
        ),
        const SizedBox(width: 10,)
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
