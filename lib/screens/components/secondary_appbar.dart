import 'package:flutter/material.dart';

class SecondaryAppbar extends StatelessWidget implements PreferredSizeWidget {
  const SecondaryAppbar({
    super.key,
    this.title,
  });

  final String? title;

  @override
  Widget build(BuildContext context) => AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        title: Text(
          title ?? '',
          style: TextStyle(
            fontSize: 16,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
      );

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
