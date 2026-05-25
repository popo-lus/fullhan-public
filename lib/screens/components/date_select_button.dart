import 'package:flutter/material.dart';
import 'package:fullhan/screens/components/day_week_toggle.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class DateSelectButton extends ConsumerWidget {
  const DateSelectButton({
    required this.isKoanCal,
    required this.dateText,
    required this.dateButtonOnPressed,
    required this.calIconOnPress,
    this.isWeekSelected,
    this.onToggle,
    super.key,
  });

  final bool isKoanCal;
  final String dateText;
  final VoidCallback dateButtonOnPressed;
  final VoidCallback calIconOnPress;
  final bool? isWeekSelected;
  final VoidCallback? onToggle;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Padding(
        padding: const EdgeInsets.all(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          height: 32,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                ),
                onPressed: dateButtonOnPressed,
                child: Text(
                  dateText,
                  style: const TextStyle(fontSize: 15),
                ),
              ),
              ElevatedButton(
                onPressed: calIconOnPress,
                style: ElevatedButton.styleFrom(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  minimumSize: const Size(0, 32),
                  padding: const EdgeInsets.all(8),
                ),
                child: const Icon(Icons.calendar_today_outlined),
              ),
              const Spacer(),
              if (isKoanCal)
                DayWeekToggle(
                  isWeekSelected: isWeekSelected!,
                  onToggle: () => onToggle!(),
                ),
            ],
          ),
        ),
      );
}
