import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class DayWeekToggle extends HookWidget {
  const DayWeekToggle({
    required this.isWeekSelected,
    required this.onToggle,
    super.key,
  });
  final bool isWeekSelected;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: isWeekSelected
                ? colorScheme.primary
                : colorScheme.surfaceContainerHighest,
            foregroundColor: isWeekSelected
                ? colorScheme.onPrimary
                : colorScheme.onSurfaceVariant,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                bottomLeft: Radius.circular(8),
              ),
            ),
            minimumSize: const Size(0, 32),
            padding: const EdgeInsets.symmetric(horizontal: 12),
          ),
          onPressed: onToggle,
          child: const Text('週ごと', style: TextStyle(fontSize: 13)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: isWeekSelected
                ? colorScheme.surfaceContainerHighest
                : colorScheme.primary,
            foregroundColor: isWeekSelected
                ? colorScheme.onSurfaceVariant
                : colorScheme.onPrimary,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
            ),
            minimumSize: const Size(0, 32),
            padding: const EdgeInsets.symmetric(horizontal: 12),
          ),
          onPressed: onToggle,
          child: const Text('日ごと', style: TextStyle(fontSize: 13)),
        ),
      ],
    );
  }
}
