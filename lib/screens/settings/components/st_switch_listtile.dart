import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class StSwitchListtile extends ConsumerWidget {
  const StSwitchListtile({
    required this.mainText,
    required this.icon,
    required this.onChanged,
    required this.value,
    super.key,
    this.subText,
    this.maxLines = 1,
  });

  final String mainText;
  final String? subText;
  final Icon icon;
  final bool value;
  final ValueChanged<bool> onChanged;
  final int maxLines;

  @override
  Widget build(BuildContext context, WidgetRef ref) => SwitchListTile(
        contentPadding: const EdgeInsets.only(left: 24, right: 24),
        secondary: icon,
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
        value: value,
        onChanged: onChanged,
      );
}
