import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppMenu extends StatelessWidget {
  AppMenu({super.key, required this.menuList});
  final List<PopupMenuEntry> menuList;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      icon: const Icon(Icons.menu, color: Colors.white,),
      itemBuilder: (context) => menuList,
      offset: const Offset(0, 40),
    );
  }
}
