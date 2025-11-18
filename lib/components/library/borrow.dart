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
    final borrowedItems = _libraryController.libraryBorrowItems;
    return Obx(() {
      if (!isConnected.value) {
        return const Center(
          child: Text("ไม่สามารถเชื่อมต่ออินเทอร์เน็ตได้ในขณะนี้ กรุณาลองใหม่อีกครั้ง", style: const TextStyle(color: Colors.red,)),
        );
      }
      else if (borrowedItems.isEmpty) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }

      return Column(
        children: [
          if (borrowedItems['books'] != null && borrowedItems['books'].isNotEmpty)
            ...List.generate(borrowedItems['books'].length, (index) {
              final book = borrowedItems['books'][index];
              return Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextHeader(
                      title: "Title: ${book['title']}",
                      description: "Id: ${book['id']}",
                    ),
                    Text(
                      "Due Date: ${book['date_due']}",
                      style: const TextStyle(color: Colors.red),
                    ),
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
