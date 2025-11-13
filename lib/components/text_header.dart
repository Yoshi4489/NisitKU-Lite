import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TextHeader extends StatelessWidget {
  final String title;
  const TextHeader({ super.key, required, required this.title });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(

      ),
      child: Text(title, style: Theme.of(context).textTheme.titleLarge,),
    );
  }
}