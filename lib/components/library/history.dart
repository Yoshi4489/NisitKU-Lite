import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nisitku_lite/components/text_header.dart';
import 'package:nisitku_lite/controllers/library_controller.dart';
import 'package:nisitku_lite/utils/check_internet_connnection.dart';

class History extends StatefulWidget {
  const History({super.key});

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
  final LibraryController _libraryController = Get.find();
  final RxBool isConnected = true.obs;

  @override
  void initState() {
    super.initState();
    getConnection();
    _libraryController.getLibraryHistoryItems();
  }

  void getConnection() async {
    bool status = await checkInternetConnection();
    isConnected.value = status;
  }

  @override
  Widget build(BuildContext context) {
    final historyItems = _libraryController.libraryHistoryItems;

    return Obx(() {
      if (!isConnected.value && historyItems.isEmpty) {
        return const Center(
          child: Text(
            "ไม่สามารถเชื่อมต่ออินเทอร์เน็ตได้ในขณะนี้ กรุณาลองใหม่อีกครั้ง",
            style: TextStyle(color: Colors.red),
          ),
        );
      }

      if (historyItems.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      final books = historyItems['books'] ?? [];

      return Column(
        children: [
          if (books.isNotEmpty)
            ...books.map((book) => Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextHeader(
                    title: "Title: ${book['title']}",
                    description: "Id: ${book['id']}",
                  ),
                ],
              ),
            ))
          else
            const Text(
              "ไม่พบประวัติการยืม ณ ขณะนี้",
              style: TextStyle(color: Colors.red),
            ),
        ],
      );
    });
  }
}
