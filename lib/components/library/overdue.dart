import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nisitku_lite/components/text_header.dart';
import 'package:nisitku_lite/controllers/library_controller.dart';
import 'package:nisitku_lite/utils/check_internet_connnection.dart';
import 'package:flutter/material.dart';

class OverDue extends StatefulWidget {
  const OverDue({super.key});

  @override
  State<OverDue> createState() => _OverDueState();
}

class _OverDueState extends State<OverDue> {
  final RxBool isConnected = true.obs;
  final LibraryController _libraryController = Get.find();

  @override
  void initState() {
    super.initState();
    getConnection();
    _libraryController.getLibraryOverDueItems();
  }

  void getConnection() async {
    final status = await checkInternetConnection();
    isConnected.value = status;
  }

  @override
  Widget build(BuildContext context) {
    final overDueItems = _libraryController.libraryOverDueItems;

    return Obx(() {
      if (!isConnected.value && overDueItems.isEmpty) {
        return const Center(
          child: Text(
            "ไม่สามารถเชื่อมต่ออินเทอร์เน็ตได้ในขณะนี้ กรุณาลองใหม่อีกครั้ง",
            style: TextStyle(color: Colors.red),
          ),
        );
      }

      if (overDueItems.isEmpty) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }

      final books = overDueItems['books'] ?? [];

      return Column(
        children: [
          if (books.isNotEmpty)
            ...books.map(
                  (book) => Container(
                padding: const EdgeInsets.all(8),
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
              ),
            )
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
