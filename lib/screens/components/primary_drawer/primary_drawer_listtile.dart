import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PrimaryDrawerListtile extends ConsumerWidget {
  const PrimaryDrawerListtile({
    required this.text,
    required this.icon,
    required this.onTap,
    super.key,
  });

  final String text;
  final Icon icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) => ListTile(
        contentPadding: const EdgeInsets.only(left: 23),
        leading: icon,
        title: Text(text),
        onTap: onTap,
      );
}
