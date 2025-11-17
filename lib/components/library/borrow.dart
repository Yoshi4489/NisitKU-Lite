import 'package:flutter/cupertino.dart';
import 'package:nisitku_lite/components/text_header.dart';
import 'package:nisitku_lite/controllers/library_controller.dart';
import 'package:get/get.dart';
import 'package:nisitku_lite/utils/check_internet_connnection.dart';
import 'package:flutter/material.dart';

class Borrow extends StatelessWidget {
  Borrow({super.key}) {
    checkConnection();
  }

  final LibraryController _libraryController = Get.find();
  final isConnected = true.obs;

  void checkConnection() async {
    final status = await checkNetworkConnectivity();
    isConnected.value = status;
  }

  @override
  Widget build(BuildContext context) {
    final borrowedItems = _libraryController.libraryBorrowItem;
    return Obx(() {
      if (!isConnected.value) {
        return const Center(
          child: Text("ไม่สามารถเชื่อมต่ออินเทอร์เน็ตได้ในขณะนี้ กรุณาลองใหม่อีกครั้ง", style: const TextStyle(color: Colors.red,)),
        );
      }
      else if (borrowedItems.isEmpty) {
        return const Center(
          child: Text("ไม่พบรายการ การยืม ณ ขณะนี้", style: const TextStyle(color: Colors.red,)),
        );
      }

      return Column(
        children: [
          Card(
            child: Column(
              children: [
                TextHeader(title: borrowedItems['title'], description: borrowedItems['id'],),
                Text("due date: ${borrowedItems['date_due']}"),
              ],
            ),
          )
        ],
      );
    });
  }
}
