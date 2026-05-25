import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class StListtileWithDropdown extends ConsumerWidget {
  const StListtileWithDropdown({
    required this.mainText,
    required this.icon,
    required this.dropdownMenuEntries,
    required this.onSelected,
    required this.initialSelection,
    this.subText,
    this.maxLines = 1,
    super.key,
  });

  final String mainText;
  final String? subText;
  final Icon icon;
  final int maxLines;
  final List<DropdownMenuEntry<String>> dropdownMenuEntries;
  final ValueChanged<String?>? onSelected;
  final String? initialSelection;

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
        trailing: DropdownMenu(
          width: 80,
          inputDecorationTheme: const InputDecorationTheme(
            isDense: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            constraints: BoxConstraints(
              maxHeight: 48,
            ),
          ),
          dropdownMenuEntries: dropdownMenuEntries,
          onSelected: onSelected,
          initialSelection: initialSelection,
        ),
      );
}
