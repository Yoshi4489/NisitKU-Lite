import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nisitku_lite/controllers/auth_controller.dart';

class AppMenu extends StatelessWidget {
  AppMenu({super.key, required this.menuList});
  final List<PopupMenuEntry> menuList;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      icon: Icon(Icons.menu, color: Colors.white,),
      itemBuilder: (context) => menuList,
      offset: Offset(0, 40),
    );
  }
}
