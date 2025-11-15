import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TextHeader extends StatelessWidget {
  final String title;
  final String description;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  const TextHeader({
  super.key, required,
  required this.title, this.description = '',
  this.mainAxisAlignment = MainAxisAlignment.start,
  this.crossAxisAlignment = CrossAxisAlignment.start
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        Text(
          description,
          style: Theme.of(context).textTheme.titleSmall,
        )
      ],
    );
  }
}
