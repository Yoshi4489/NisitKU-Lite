import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nisitku_lite/controllers/library_controller.dart';
import 'package:nisitku_lite/utils/check_internet_connnection.dart';
import 'package:flutter/material.dart';

class OverDue extends StatelessWidget {
  final isConnected = true.obs;
  final LibraryController libraryController = Get.find();

  void getConnection() async{
    final status = await checkInternetConnection();
    isConnected.value = status;
  }

  @override
  Widget build(BuildContext context) {
    final overDueItems = libraryController.libraryOverDue;
    return Obx(() {
      if (!isConnected.value) {
        return const Center(
          child: Text("ไม่สามารถเชื่อมต่ออินเทอร์เน็ตได้ในขณะนี้ กรุณาลองใหม่อีกครั้ง", style: const TextStyle(color: Colors.red),),
        );
      } else if (overDueItems.isEmpty) {
        return const Center(
          child: Text("ไม่พบรายการ การส่งคืนล่าช้า ณ ขณะนี้", style: const TextStyle(color: Colors.red),),
        );
      }
      else {
        return Text("");
      }
    });
  }
}