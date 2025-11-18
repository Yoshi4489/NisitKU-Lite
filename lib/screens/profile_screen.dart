import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:nisitku_lite/components/appBar/navbar.dart';
import 'package:nisitku_lite/components/library/borrow.dart';
import 'package:nisitku_lite/components/library/history.dart';
import 'package:nisitku_lite/components/library/overdue.dart';
import 'package:nisitku_lite/components/text_header.dart';
import 'package:nisitku_lite/controllers/auth_controller.dart';
import 'package:get/get.dart';
import 'package:nisitku_lite/utils/check_internet_connnection.dart';
import 'package:nisitku_lite/utils/offline_save_service.dart';

class ProfileScreen extends StatelessWidget {
  final AuthController _authController = Get.find();
  final isConnected = true.obs;
  final Rxn<Widget> page = Rxn<Widget>();

  // Call checkConnection() once in the constructor
  ProfileScreen({super.key}) {
    checkConnection();
  }

  void changeWidget(String key) {
    if (key == "Borrow") {
      page.value = Borrow();
    } else if (key == "Overdue") {
      page.value = OverDue();
    } else {
      page.value = History();
    }
  }

  void checkConnection() async {
    // Use the more robust check for actual internet access
    bool status = await checkInternetConnection();
    isConnected.value = status;
  }

  @override
  Widget build(BuildContext context) {
    final userMap = _authController.user;
    return Scaffold(
      appBar: NavBar(title: "Profile"),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TextHeader(
              title: "STUDENT INFO",
              description: "ข้อมูลนิสิต",
            ),
            const SizedBox(height: 30,),
            Row(
              children: [
                // Wrap the changing widget in Obx
                Obx(() => SizedBox(
                  width: 100,
                  height: 100,
                  child: ClipOval(
                    child: isConnected.value
                        ? Image.network(userMap['img_profile'], fit: BoxFit.cover)
                        : loadImageOfflineSync('img_profile'), // Assuming this is a non-network placeholder
                  ),
                )),
                const SizedBox(width: 20,),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AutoSizeText(
                        "ชื่อนิสิต : ${userMap['name_th']}",
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                        maxLines: 2,
                      ),
                      AutoSizeText(
                        "รหัสนิสิต : ${userMap['id']}",
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                        maxLines: 2,
                      )
                    ],
                  ),
                )
              ],
            ),
            const SizedBox(height: 20,),
            Row(
              children: [
                const Icon(Icons.account_circle),
                const SizedBox(width: 10,),
                Expanded(
                    child: AutoSizeText(
                      "ชื่ออาจารย์ที่ปรึกษา : ${userMap['advname_th']}",
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    )
                )
              ],
            ),
            Row(
              children: [
                const Icon(Icons.email),
                const SizedBox(width: 10,),
                Expanded(
                    child: AutoSizeText(
                      "เมลอาจารย์ที่ปรึกษา : ${userMap['adv_email']}",
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    )
                )
              ],
            ),
            const SizedBox(height: 20,),
            const Divider(
              height: 5,
              thickness: 2,
              color: Colors.grey,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildIconButton(Icons.book, "รายการยืม", () => changeWidget("Borrow")),
                _buildIconButton(Icons.timer_off, "เกินกำหนดส่ง", () => changeWidget("Overdue")),
                _buildIconButton(Icons.history_sharp, "ประวัติการยืม", () => changeWidget("History"), showRightBorder: false)
              ],
            ),
            const Divider(
              height: 5,
              thickness: 2,
              color: Colors.grey,
            ),
            Obx(() => page.value ?? Borrow())
          ],
        ),
      ),
    );
  }
}

Widget _buildIconButton(IconData icon, String title, Function action, {bool showRightBorder = true}) {
  return Expanded(
    child: InkWell(
      onTap: () => action(),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            border: Border(
              right: showRightBorder
                  ? const BorderSide(color: Colors.grey)
                  : BorderSide.none,
            )
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon),
            const SizedBox(height: 5,),
            Text(title)
          ],
        ),
      ),
    ),
  );
}