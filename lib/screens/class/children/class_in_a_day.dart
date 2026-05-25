import 'package:community_material_icon/community_material_icon.dart';
import 'package:flutter/material.dart';
import 'package:fullhan/models/class/app_entity.dart';
import 'package:fullhan/screens/class/view_model.dart';
import 'package:fullhan/screens/components/cal_item_card.dart';
import 'package:fullhan/screens/components/error_card.dart';
import 'package:fullhan/screens/components/info_card.dart';
import 'package:fullhan/screens/components/no_item_card.dart';
import 'package:fullhan/utils/date_formatter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:swipe_to/swipe_to.dart';

class ClassInADayWidget extends HookConsumerWidget {
  const ClassInADayWidget({
    required this.classDate,
    required this.isWeekSelected,
    super.key,
  });

  final ValueNotifier<DateTime> classDate;
  final ValueNotifier<bool> isWeekSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(
      classPageVMProvider(classDate.value, isWeekSelected.value),
    );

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
                  classDate.value.subtract(const Duration(days: 1));
            },
            onLeftSwipe: (_) {
              classDate.value = classDate.value.add(const Duration(days: 1));
            },
            child: (state.classes.items.isNotEmpty)
                ? ListView.builder(
                    itemCount: state.classes.items.length,
                    itemBuilder: (context, index) {
                      final item = state.classes.items[index];
                      return CalItemCard(
                        isKoanCal: true,
                        itemIcon: _getIcon(item.classPeriod),
                        itemSummary: item.summary,
                        itemDate:
                            '${DateFormatter.hHmm(item.startDate)} 〜 ${DateFormatter.hHmm(item.endDate)}',
                        itemLocation: item.location,
                        classStatus: item.classStatus as ClassStatus?,
                      );
                    },
                  )
                // 以下、リストが空の時
                : const NoItemCard(
                    text: 'KOANにこの日の授業は登録されていません',
                  ),
          ),
          error: (error, stackTrace) => ListView(
            children: [
              Builder(
                builder: (context) {
                  if (error.toString().contains(
                        'ただいまサーバーが混雑しています。しばらく時間をおいてから再度お試しください。',
                      )) {
                    return const Column(
                      children: [
                        ErrorCard(
                          text: 'KOANのサーバーが混雑しています。\nしばらく時間をおいてから再度お試しください。',
                        ),
                        InfoCard(
                          text:
                              'KOANの仕様により、アプリにご登録後、初回利用時にこのようなエラーが発生することがあります。\n1日程度お待ちいただき、それでも問題が解決しない場合は、左のメニューからお問い合わせください。',
                        ),
                      ],
                    );
                  }
                  return const ErrorCard(
                    text: 'KOANより時間割情報を取得できませんでした',
                  );
                },
              ),
            ],
          ),
          loading: () => const Center(
            child: CircularProgressIndicator(),
          ),
        ),
      ),
    );
  }

  IconData _getIcon(int classPeriod) {
    switch (classPeriod) {
      case 1:
        return CommunityMaterialIcons.numeric_1_circle_outline;
      case 2:
        return CommunityMaterialIcons.numeric_2_circle_outline;
      case 3:
        return CommunityMaterialIcons.numeric_3_circle_outline;
      case 4:
        return CommunityMaterialIcons.numeric_4_circle_outline;
      case 5:
        return CommunityMaterialIcons.numeric_5_circle_outline;
      case 6:
        return CommunityMaterialIcons.numeric_6_circle_outline;
      default:
        return Icons.calendar_month_outlined;
    }
  }
}
