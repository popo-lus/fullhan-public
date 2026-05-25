// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_entity.freezed.dart';
part 'app_entity.g.dart';

@freezed
abstract class Assignments with _$Assignments {
  @JsonSerializable(explicitToJson: true)
  const factory Assignments({
    required DateTime lastUpdated,
    required List<AssignmentItem> items,
  }) = _Assignments;

  factory Assignments.fromJson(Map<String, dynamic> json) =>
      _$AssignmentsFromJson(json);
}

@freezed
abstract class AssignmentItem with _$AssignmentItem {
  const factory AssignmentItem({
    required DateTime date,
    required String summary,
    required String uid,
    String? description,
  }) = _AssignmentItem;

  factory AssignmentItem.fromJson(Map<String, dynamic> json) =>
      _$AssignmentItemFromJson(json);
}
