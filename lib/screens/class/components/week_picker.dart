import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class WeekPicker extends StatelessWidget {
  const WeekPicker({
    required this.selectedWeekIndex,
    required this.onSelectedItemChanged,
    required this.weeks,
    required this.onPressed,
    super.key,
  });

  final int selectedWeekIndex;
  final ValueChanged<int> onSelectedItemChanged;
  final List<String> weeks;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 300,
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: Text(
                '週を選択してください',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: CupertinoPicker(
                itemExtent: 40,
                scrollController: FixedExtentScrollController(
                  initialItem: selectedWeekIndex,
                ),
                onSelectedItemChanged: onSelectedItemChanged,
                children: weeks
                    .map(
                      (week) => Center(
                        child: Text(
                          week,
                          style: const TextStyle(fontFamily: 'M PLUS 1p'),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: ElevatedButton(
                onPressed: onPressed,
                child: const Text('決定'),
              ),
            ),
          ],
        ),
      );
}
