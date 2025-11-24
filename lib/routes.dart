import 'package:get/get.dart';
import 'package:nisitku_lite/screens/checkin_screen.dart';
import 'package:nisitku_lite/screens/grade_screen.dart';
import 'package:nisitku_lite/screens/home_screen.dart';
import 'package:nisitku_lite/screens/initialization_screen.dart';
import 'package:nisitku_lite/screens/login_screen.dart';
import 'package:nisitku_lite/screens/profile_screen.dart';
import 'package:nisitku_lite/screens/welcome_screen.dart';

final List<GetPage> routes = [
  GetPage(
    name: '/initialization',
    page: () => const InitializationScreen(),
  ),
  GetPage(
    name: '/welcome',
    page: () => const WelcomeScreen(),
  ),
  GetPage(
    name: '/login',
    page: () => const LoginScreen(),
  ),
  GetPage(
    name: '/home',
    page: () => HomeScreen(),
  ),
  GetPage(
    name: '/profile',
    page: () => ProfileScreen(),
  ),
  GetPage(
      name: '/grade',
      page: () => const GradeScreen(),
  ),
  GetPage(
    name: '/check-in',
    page: () => const CheckInScreen(),
  )
];
