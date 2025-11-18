import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nisitku_lite/components/text_header.dart';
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
    final overDueItems = libraryController.libraryOverDueItems;
    return Obx(() {
      if (!isConnected.value) {
        return const Center(
          child: Text("ไม่สามารถเชื่อมต่ออินเทอร์เน็ตได้ในขณะนี้ กรุณาลองใหม่อีกครั้ง", style: const TextStyle(color: Colors.red),),
        );
      } else if (overDueItems.isEmpty) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }

      return Column(
        children: [
          if (overDueItems['books'] != null && overDueItems['books'].isNotEmpty)
            ...List.generate(overDueItems['books'].length, (index) {
              final book = overDueItems['books'][index];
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