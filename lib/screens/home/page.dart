import 'package:auto_route/auto_route.dart';
import 'package:community_material_icon/community_material_icon.dart';
import 'package:flutter/material.dart';
import 'package:fullhan/models/assignment/app_entity.dart';
import 'package:fullhan/models/class/app_entity.dart';
import 'package:fullhan/screens/components/error_card.dart';
import 'package:fullhan/screens/home/components/home_list_card.dart';
import 'package:fullhan/screens/home/components/home_list_card_content.dart';
import 'package:fullhan/screens/home/components/home_potipoti_ad_card.dart';
import 'package:fullhan/screens/home/components/home_url_card.dart';
import 'package:fullhan/screens/home/view_model.dart';
import 'package:fullhan/utils/date_formatter.dart';
import 'package:fullhan/utils/result.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

@RoutePage()
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homePageVMProvider);

    return RefreshIndicator(
      onRefresh: () async => ref.read(homePageVMProvider.notifier).refresh(),
      child: state.when(
        data: (data) => ListView(
          children: [
            const HomeUrlCard(),
            HomeListCard(
              headerIcon: Icons.checklist_outlined,
              headerTitle: '今日の課題',
              child: () {
                if (data.isAssignmentsLoading || data.assignments == null) {
                  return Center(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      width: 32,
                      height: 32,
                      child: const CircularProgressIndicator(),
                    ),
                  );
                }
                switch (data.assignments!) {
                  case Ok<Assignments>(value: final assignments):
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (assignments.items.isNotEmpty)
                          for (int i = 0; i < assignments.items.length; i++)
                            HomeListCardContent(
                              contentIcon: Icons.assignment_outlined,
                              contentTitle: assignments.items[i].summary,
                              contentSubtitle: DateFormatter.hHmmss(
                                assignments.items[i].date,
                              ),
                            ),
                        if (assignments.items.isEmpty)
                          const HomeListCardContent(
                            contentIcon: Icons.info_outline_rounded,
                            contentTitle: '今日締切の課題はありません',
                          ),
                      ],
                    );
                  case Error<Assignments>():
                    return const HomeListCardContent(
                      contentIcon: Icons.error_outline_rounded,
                      contentTitle: 'エラーが発生しました。',
                    );
                }
              }(),
            ),
            HomeListCard(
              headerIcon: Icons.table_chart_rounded,
              headerTitle: '今日の時間割',
              child: () {
                if (data.isClassesLoading || data.classes == null) {
                  return Center(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      width: 32,
                      height: 32,
                      child: const CircularProgressIndicator(),
                    ),
                  );
                }
                switch (data.classes!) {
                  case Ok<Classes>(value: final classes):
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (classes.items.isNotEmpty)
                          for (int i = 0; i < classes.items.length; i++)
                            HomeListCardContent(
                              contentIcon:
                                  _getIcon(classes.items[i].classPeriod),
                              contentTitle: classes.items[i].summary,
                              contentSubtitle: classes.items[i].location,
                            ),
                        if (classes.items.isEmpty)
                          const HomeListCardContent(
                            contentIcon: Icons.info_outline_rounded,
                            contentTitle: '今日の授業はありません',
                          ),
                      ],
                    );
                  case Error<Classes>():
                    return const HomeListCardContent(
                      contentIcon: Icons.error_outline_rounded,
                      contentTitle: 'エラーが発生しました。',
                    );
                }
              }(),
            ),
            const HomePotipotiAdCard(),
          ],
        ),
        error: (error, stack) => ListView(
          children: const [
            ErrorCard(
              text: 'エラーが発生しました。\nしばらく時間をおいてから再度お試しください。',
            ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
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
