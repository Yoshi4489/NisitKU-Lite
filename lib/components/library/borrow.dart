import 'package:flutter/cupertino.dart';
import 'package:nisitku_lite/components/text_header.dart';
import 'package:nisitku_lite/controllers/library_controller.dart';
import 'package:get/get.dart';
import 'package:nisitku_lite/utils/check_internet_connnection.dart';
import 'package:flutter/material.dart';

class Borrow extends StatefulWidget {
  const Borrow({super.key});

  @override
  State<Borrow> createState() => _BorrowState();
}

class _BorrowState extends State<Borrow> {
  final LibraryController _libraryController = Get.find();
  final RxBool isConnected = true.obs;

  @override
  void initState() {
    super.initState();
    checkConnection();
    _libraryController.getLibraryBorrowItems();
  }

  void checkConnection() async {
    final status = await checkNetworkConnectivity();
    isConnected.value = status;
  }

  @override
  Widget build(BuildContext context) {
    final borrowedItems = _libraryController.libraryBorrowItems;

    return Obx(() {
      if (!isConnected.value && borrowedItems.isEmpty) {
        return const Center(
          child: Text(
            "ไม่สามารถเชื่อมต่ออินเทอร์เน็ตได้ในขณะนี้ กรุณาลองใหม่อีกครั้ง",
            style: TextStyle(color: Colors.red),
          ),
        );
      }

      if (borrowedItems.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      final books = borrowedItems['books'] ?? [];

      return Column(
        children: [
          if (books.isNotEmpty)
            ...books.map((book) => Container(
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
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ))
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
