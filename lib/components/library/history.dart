import 'package:flutter/cupertino.dart';
import 'package:nisitku_lite/components/text_header.dart';
import 'package:nisitku_lite/controllers/library_controller.dart';
import 'package:get/get.dart';
import 'package:nisitku_lite/utils/check_internet_connnection.dart';
import 'package:flutter/material.dart';

class History extends StatelessWidget {
  final LibraryController _libraryController = Get.find();
  final isConnected = true.obs;

  void getConnection() async{
    bool status = await checkInternetConnection();
    isConnected.value = status;
  }

  @override
  Widget build(BuildContext context) {
    final historyItems = _libraryController.libraryHistoryItems;
    return Obx(() {
      if (!isConnected.value) {
        return const Center(
          child: Text("ไม่สามารถเชื่อมต่ออินเทอร์เน็ตได้ในขณะนี้ กรุณาลองใหม่อีกครั้ง", style: const TextStyle(color: Colors.red),),
        );
      } else if (historyItems.isEmpty) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }

      return Column(
        children: [
          if (historyItems['books'].isNotEmpty && historyItems['books'] != null)
            ...List.generate(historyItems['books'].length, (index) {
              final book = historyItems['books'][index];
              return Container(
                child: Column(
                  children: [
                    TextHeader(title: "Title: ${book['title']}", description: "Id: ${book['id']}",),
                  ],
                ),
              );
            })
          else
            const Text(
              "ไม่พบรายการการยืม ณ ขณะนี้",
              style: TextStyle(color: Colors.red),
            ),
        ],
      );
    });
  }
}
