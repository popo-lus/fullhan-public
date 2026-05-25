import 'package:flutter/material.dart';

class StCategoryText extends StatelessWidget {
  const StCategoryText({
    required this.text,
    super.key,
  });

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(left: 16, top: 20, bottom: 4),
        child: Text(
          text,
          style: TextStyle(color: Theme.of(context).colorScheme.primary),
        ),
      );
}
