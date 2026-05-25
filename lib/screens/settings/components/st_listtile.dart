import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class StListtile extends ConsumerWidget {
  const StListtile({
    required this.mainText,
    required this.icon,
    required this.onTap,
    super.key,
    this.subText,
    this.maxLines = 1,
  });

  final String mainText;
  final String? subText;
  final Icon icon;
  final VoidCallback onTap;
  final int maxLines;

  @override
  Widget build(BuildContext context, WidgetRef ref) => ListTile(
        contentPadding: const EdgeInsets.only(left: 24, right: 24),
        leading: icon,
        title: Text(
          mainText,
          style: TextStyle(
            fontSize: 18,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        subtitle: (subText != null)
            ? Text(
                subText!,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.outline,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: maxLines,
              )
            : null,
        onTap: onTap,
      );
}
