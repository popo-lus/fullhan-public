import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fullhan/screens/class/children/class_in_a_day.dart';
import 'package:fullhan/screens/class/children/class_in_a_week.dart';
import 'package:fullhan/screens/class/components/week_picker.dart';
import 'package:fullhan/screens/class/view_model.dart';
import 'package:fullhan/screens/components/date_select_button.dart';
import 'package:fullhan/utils/date_formatter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

@RoutePage()
class ClassPage extends HookConsumerWidget {
  const ClassPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final classDate = useState(DateTime.now());
    final selectedWeekIndex = useState<int>(0);
    final isWeekSelected = useState<bool>(true);

    return Column(
      children: [
        DateSelectButton(
          isKoanCal: true,
          isWeekSelected: isWeekSelected.value,
          dateText: (isWeekSelected.value)
              ? '${DateFormatter.mMdd(classDate.value.subtract(Duration(days: classDate.value.weekday - 1)))} ~ ${DateFormatter.mMdd(classDate.value.subtract(Duration(days: classDate.value.weekday - 1)).add(const Duration(days: 6)))}'
              : '${DateFormatter.mMdd(classDate.value)} (${DateFormatter.weekdayNames[classDate.value.weekday - 1]})',
          dateButtonOnPressed: (isWeekSelected.value)
              ? () async {
                  final weeks = _weekList;
                  final monday = classDate.value
                      .subtract(Duration(days: classDate.value.weekday - 1));
                  selectedWeekIndex.value =
                      _getSelectedWeekIndex(weeks, monday);

                  await showModalBottomSheet(
                    context: context,
                    builder: (context) => WeekPicker(
                      selectedWeekIndex: selectedWeekIndex.value,
                      onSelectedItemChanged: (value) {
                        selectedWeekIndex.value = value;
                      },
                      weeks: weeks,
                      onPressed: () {
                        final oneYearAgo =
                            DateTime.now().subtract(const Duration(days: 365));
                        final startOfRange = oneYearAgo.subtract(
                          Duration(days: oneYearAgo.weekday - 1),
                        ); // 1年前の週の月曜日

                        final selectedStartOfWeek = startOfRange
                            .add(Duration(days: selectedWeekIndex.value * 7));

                        classDate.value = selectedStartOfWeek;

                        Navigator.pop(context);
                      },
                    ),
                  );
                }
              : () async {
                  final DateTime? selectedDate = await showDatePicker(
                    locale: const Locale('ja'),
                    context: context,
                    initialDate: classDate.value,
                    firstDate: DateTime(DateTime.now().year - 1),
                    lastDate: DateTime(DateTime.now().year + 1),
                  );
                  if (selectedDate != null) {
                    classDate.value = selectedDate;
                  }
                },
          calIconOnPress: () {
            classDate.value = DateTime.now();
          },
          onToggle: () {
            isWeekSelected.value = !isWeekSelected.value;
            ref
                .read(
                  classPageVMProvider(classDate.value, isWeekSelected.value)
                      .notifier,
                )
                .refresh();
          },
        ),
        Expanded(
          child: (isWeekSelected.value)
              ? ClassInAWeekWidget(
                  classDate: classDate,
                  isWeekSelected: isWeekSelected,
                )
              : ClassInADayWidget(
                  classDate: classDate,
                  isWeekSelected: isWeekSelected,
                ),
        ),
      ],
    );
  }

  List<String> get _weekList {
    // 現在の日付を基準に前後1年間の全ての週の開始日(月曜日)を計算
    final now = DateTime.now();
    final oneYearAgo = now.subtract(const Duration(days: 365));
    final startOfRange = oneYearAgo
        .subtract(Duration(days: oneYearAgo.weekday - 1)); // 1年前の週の月曜日

    // 前後1年間の週をリストとして生成
    final weeks = List.generate(104, (index) {
      final startOfWeek = startOfRange.add(Duration(days: index * 7));
      final endOfWeek = startOfWeek.add(const Duration(days: 6));
      return '${startOfWeek.year}/${startOfWeek.month}/${startOfWeek.day}(月) ~ ${endOfWeek.year}/${endOfWeek.month}/${endOfWeek.day}(日)';
    });

    return weeks;
  }

  int _getSelectedWeekIndex(List weeks, DateTime selectedMonday) =>
      weeks.indexWhere(
        (week) => week.startsWith(
          '${selectedMonday.year}/${selectedMonday.month}/${selectedMonday.day}',
        ),
      );
}
