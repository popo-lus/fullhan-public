import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:fullhan/models/class/app_entity.dart';
import 'package:fullhan/models/settings/app_entity.dart';
import 'package:fullhan/repositories/settings/repository.dart';
import 'package:fullhan/screens/class/components/class_card.dart';
import 'package:fullhan/screens/class/view_model.dart';
import 'package:fullhan/screens/components/error_card.dart';
import 'package:fullhan/screens/components/info_card.dart';
import 'package:fullhan/utils/date_formatter.dart';
import 'package:fullhan/utils/result.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:swipe_to/swipe_to.dart';

class ClassInAWeekWidget extends HookConsumerWidget {
  const ClassInAWeekWidget({
    required this.classDate,
    required this.isWeekSelected,
    super.key,
  });
  final ValueNotifier<DateTime> classDate;
  final ValueNotifier<bool> isWeekSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state =
        ref.watch(classPageVMProvider(classDate.value, isWeekSelected.value));

    final settings = ref.watch(settingsRepositoryProvider).getSettings();
    final settingsData = useMemoized(
      () {
        switch (settings) {
          case Ok<Settings>():
            return (
              maxClassesInTimetable: settings.value.maxClassesInTimetable,
              shouldShowSaturdayInTimetable:
                  settings.value.shouldShowSaturdayInTimetable,
              shouldShowTimeInTimetable:
                  settings.value.shouldShowTimeInTimetable,
            );
          case Error<Settings>():
            return (
              maxClassesInTimetable: 6,
              shouldShowSaturdayInTimetable: false,
              shouldShowTimeInTimetable: false,
            );
        }
      },
      [settings],
    );

    final DateTime startDate =
        classDate.value.subtract(Duration(days: classDate.value.weekday - 1));
    const classStartTimes = [
      '8:50',
      '10:30',
      '13:30',
      '15:10',
      '16:50',
      '18:30',
      '20:10',
    ];
    const classEndTimes = [
      '10:20',
      '12:00',
      '15:00',
      '16:40',
      '18:20',
      '20:00',
      '21:40',
    ];

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: child,
      ),
      child: RefreshIndicator(
        onRefresh: () async {
          ref
              .read(
                classPageVMProvider(classDate.value, isWeekSelected.value)
                    .notifier,
              )
              .refresh();
        },
        key: ValueKey(classDate.value),
        child: state.when(
          data: (state) => SwipeTo(
            iconOnRightSwipe: Icons.arrow_back_ios_new_rounded,
            iconOnLeftSwipe: Icons.arrow_forward_ios_rounded,
            onRightSwipe: (_) {
              classDate.value =
                  classDate.value.subtract(const Duration(days: 7));
            },
            onLeftSwipe: (_) {
              classDate.value = classDate.value.add(const Duration(days: 7));
            },
            child: Padding(
              padding: const EdgeInsets.only(left: 4, right: 8, top: 8),
              child: CustomScrollView(
                slivers: [
                  SliverFillRemaining(
                    child: LayoutGrid(
                      columnGap: 0,
                      rowGap: 0,
                      // A number of extension methods are provided for concise track sizing
                      columnSizes: [
                        if (settingsData.shouldShowTimeInTimetable) 0.4.fr,
                        if (!settingsData.shouldShowTimeInTimetable) 0.15.fr,
                        for (int i = 0;
                            i <
                                (settingsData.shouldShowSaturdayInTimetable
                                    ? 6
                                    : 5);
                            i++)
                          1.0.fr,
                      ],
                      rowSizes: [
                        0.2.fr,
                        for (int i = 0;
                            i < settingsData.maxClassesInTimetable;
                            i++)
                          1.0.fr,
                      ],
                      children: [
                        for (int i = 0;
                            i <
                                (settingsData.shouldShowSaturdayInTimetable
                                    ? 6
                                    : 5);
                            i++)
                          SizedBox.expand(
                            child: Center(
                              child: Text(
                                '${DateFormatter.md(startDate.add(Duration(days: i)))} (${DateFormatter.weekdayNames[i]})',
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                          ).withGridPlacement(
                            columnStart: i + 1,
                            rowStart: 0,
                          ),
                        if (settingsData.shouldShowTimeInTimetable)
                          for (int i = 1;
                              i <= settingsData.maxClassesInTimetable;
                              i++)
                            SizedBox.expand(
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text(
                                    classStartTimes[i - 1],
                                    style: const TextStyle(fontSize: 9),
                                  ),
                                  Text(
                                    '$i',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  Text(
                                    classEndTimes[i - 1],
                                    style: const TextStyle(fontSize: 9),
                                  ),
                                ],
                              ),
                            ).withGridPlacement(columnStart: 0, rowStart: i),
                        if (!settingsData.shouldShowTimeInTimetable)
                          for (int i = 1;
                              i <= settingsData.maxClassesInTimetable;
                              i++)
                            SizedBox.expand(
                              child: Center(
                                child: Text(
                                  '$i',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            ).withGridPlacement(columnStart: 0, rowStart: i),
                        for (final item in state.classes.items)
                          if (item.startDate.weekday <=
                                  (settingsData.shouldShowSaturdayInTimetable
                                      ? 6
                                      : 5) &&
                              item.classPeriod <=
                                  settingsData.maxClassesInTimetable)
                            SizedBox.expand(
                              child: GestureDetector(
                                child: ClassCard(
                                  summary: item.summary,
                                  cardColor:
                                      (item.classStatus == ClassStatus.none)
                                          ? Theme.of(context)
                                              .colorScheme
                                              .primaryContainer
                                          : Theme.of(context)
                                              .colorScheme
                                              .tertiaryContainer,
                                  textColor:
                                      (item.classStatus == ClassStatus.none)
                                          ? Theme.of(context)
                                              .colorScheme
                                              .onPrimaryContainer
                                          : Theme.of(context)
                                              .colorScheme
                                              .onTertiaryContainer,
                                ),
                                onTap: () {
                                  isWeekSelected.value = false;
                                  classDate.value = item.startDate;
                                },
                              ),
                            ).withGridPlacement(
                              columnStart: item.startDate.weekday,
                              rowStart: item.classPeriod,
                            ),
                        const SizedBox()
                            .withGridPlacement(columnStart: 0, rowStart: 0),
                        for (int i = 0;
                            i <
                                ((settingsData.shouldShowSaturdayInTimetable
                                            ? 6
                                            : 5) *
                                        settingsData.maxClassesInTimetable -
                                    state.classes.items.length);
                            i++)
                          const SizedBox.expand(
                            child: Card(
                              elevation: 0,
                            ),
                          ).withGridPlacement(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          error: (error, stackTrace) => ListView(
            children: [
              () {
                if (error.toString().contains(
                      'This exception was thrown because the response has a status code of 503',
                    )) {
                  return const Column(
                    children: [
                      ErrorCard(
                        text: 'KOANのサーバーが混雑しています。\nしばらく時間をおいてから再度お試しください。',
                      ),
                      InfoCard(
                        text:
                            'KOANの仕様により、アプリを初めてご利用いただく際このようなエラーが発生することがあります。\n1日程度お待ちいただき、それでも問題が解決しない場合は、左のメニューからお問い合わせください。',
                      ),
                    ],
                  );
                }
                return const ErrorCard(
                  text: 'KOANより時間割情報を取得できませんでした',
                );
              }(),
            ],
          ),
          loading: () => const Center(
            child: CircularProgressIndicator(),
          ),
        ),
      ),
    );
  }
}
