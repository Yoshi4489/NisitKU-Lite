import 'package:flutter/material.dart';
import 'package:nisitku_lite/components/appbar/drawer/app_menu.dart';
import 'package:nisitku_lite/utils/offline_save_service.dart';
import 'package:nisitku_lite/utils/check_internet_connnection.dart';
import 'package:nisitku_lite/controllers/auth_controller.dart';
import 'package:get/get.dart';

class NavBar extends StatefulWidget implements PreferredSizeWidget {
  String title;
  NavBar({super.key, required this.title});


  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  State<StatefulWidget> createState() => _NavBar();
}

class _NavBar extends State<NavBar> {
  final isConnected = true.obs;
  final AuthController _authController = Get.find();

  // 1. Call checkConnection from initState
  @override
  void initState() {
    super.initState();
    checkConnection();
  }

  void checkConnection() async{
    bool status = await checkInternetConnection();
    isConnected.value = status;
  }

  @override
  Widget build(BuildContext context) {
    final userMap = _authController.user;
    return AppBar(
      title: Text(
        widget.title,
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
        // 2. Wrap changing UI in Obx
        Obx(() => SizedBox(
          width: 40,
          height: 40,
          child: ClipOval(
            child: isConnected.value
                ? Image.network(
              userMap['img_profile'],
              fit: BoxFit.cover,
            )
                : loadImageOfflineSync('img_profile'),
          ),
        )),
        const SizedBox(width: 10,),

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
                  Get.offNamed("/check-in");
                },
                leading: const Icon(Icons.location_pin),
                title: const Text("Check in"),
              )),
              PopupMenuItem(child: ListTile(
                onTap: () {
                  _authController.logout();
                },
                leading: const Icon(Icons.exit_to_app),
                title: const Text("Logout"),
              )),
              PopupMenuItem(child: ListTile(
                onTap: () {
                  Navigator.pop(context);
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
}