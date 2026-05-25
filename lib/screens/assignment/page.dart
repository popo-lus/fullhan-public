import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fullhan/screens/assignment/view_model.dart';
import 'package:fullhan/screens/components/cal_item_card.dart';
import 'package:fullhan/screens/components/date_select_button.dart';
import 'package:fullhan/screens/components/error_card.dart';
import 'package:fullhan/screens/components/no_item_card.dart';
import 'package:fullhan/utils/date_formatter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:swipe_to/swipe_to.dart';

@RoutePage()
class AssignmentPage extends HookConsumerWidget {
  const AssignmentPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assignmentDate = useState(DateTime.now());
    final state = ref.watch(
      assignmentPageVMProvider(assignmentDate.value),
    );

    return Column(
      children: [
        DateSelectButton(
          isKoanCal: false,
          dateText:
              '${DateFormatter.mMdd(assignmentDate.value)} (${DateFormatter.weekdayNames[assignmentDate.value.weekday - 1]})',
          dateButtonOnPressed: () async {
            final DateTime? selectedDate = await showDatePicker(
              locale: const Locale('ja'),
              context: context,
              initialDate: assignmentDate.value,
              firstDate: DateTime(DateTime.now().year - 1),
              lastDate: DateTime(DateTime.now().year + 1),
            );
            if (selectedDate != null) {
              assignmentDate.value = selectedDate;
            }
          },
          calIconOnPress: () {
            assignmentDate.value = DateTime.now();
          },
        ),
        Flexible(
          child: RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(assignmentPageVMProvider);
            },
            child: SwipeTo(
              iconOnRightSwipe: Icons.arrow_back_ios_new_rounded,
              iconOnLeftSwipe: Icons.arrow_forward_ios_rounded,
              onRightSwipe: (_) {
                assignmentDate.value =
                    assignmentDate.value.subtract(const Duration(days: 1));
              },
              onLeftSwipe: (_) {
                assignmentDate.value =
                    assignmentDate.value.add(const Duration(days: 1));
              },
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: child,
                ),
                child: state.when(
                  data: (data) => (data.assignments.items.isNotEmpty)
                      ? ListView.builder(
                          key: ValueKey(assignmentDate.value),
                          itemCount: data.assignments.items.length,
                          itemBuilder: (context, index) => CalItemCard(
                            isKoanCal: false,
                            itemIcon: Icons.assignment_outlined,
                            itemSummary: data.assignments.items[index].summary,
                            itemDate: DateFormatter.hHmmss(
                              data.assignments.items[index].date,
                            ),
                            itemDescription:
                                data.assignments.items[index].description,
                          ),
                        )
                      : const NoItemCard(
                          text: 'CLEにこの日の課題は登録されていません',
                        ),
                  error: (error, stackTrace) => ListView(
                    children: const [
                      ErrorCard(
                        text: 'CLEより課題情報を取得できませんでした',
                      ),
                    ],
                  ),
                  loading: () => const Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
