import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nisitku_lite/controllers/auth_controller.dart';
import 'package:nisitku_lite/config/constants.dart';
import 'package:nisitku_lite/controllers/library_controller.dart';
import 'package:nisitku_lite/controllers/student_controller.dart';
import 'routes.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  // initialize Hive
  await Hive.initFlutter();

  // open a box
  await Hive.openBox("user_box");

  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});
  final AuthController authController = Get.put(AuthController());
  final StudentController studentController = Get.put(StudentController());
  final LibraryController libraryController = Get.put(LibraryController());

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      getPages: routes,
      initialRoute: '/initialization',
      theme: ThemeData(
        fontFamily: 'Kanit',
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromRGBO(43, 110, 73, 1),
          iconTheme: IconThemeData(color: Colors.black),
          elevation: 0.0,
        ),
        inputDecorationTheme: const InputDecorationTheme(
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(
              color: AppColors.primary,
            ),
          ),
        ),
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: Colors.black,
          selectionColor: AppColors.secondary,
          selectionHandleColor: AppColors.primary,  
        ),
      ),
      darkTheme: ThemeData(
        fontFamily: 'Kanit',
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromRGBO(13, 46, 29, 1),
          elevation: 0.0,
          titleTextStyle:
              TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
      themeMode: ThemeMode.system,
    );
  }
}
