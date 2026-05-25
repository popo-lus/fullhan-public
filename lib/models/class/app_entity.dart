// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_entity.freezed.dart';
part 'app_entity.g.dart';

@freezed
abstract class Classes with _$Classes {
  @JsonSerializable(explicitToJson: true)
  const factory Classes({
    required DateTime lastUpdated,
    required List<ClassItem> items,
  }) = _Classes;

  factory Classes.fromJson(Map<String, dynamic> json) =>
      _$ClassesFromJson(json);
}

@freezed
abstract class ClassItem with _$ClassItem {
  const factory ClassItem({
    required DateTime startDate,
    required DateTime endDate,
    required String summary,
    required String uid,
    required int classPeriod,
    required ClassStatus classStatus,
    String? location,
  }) = _ClassItem;

  factory ClassItem.fromJson(Map<String, dynamic> json) =>
      _$ClassItemFromJson(json);
}

enum ClassStatus {
  none('通常授業'),
  classroomChange('教室変更'),
  classCancel('休講');

  const ClassStatus(this.japaneseName);
  final String japaneseName;
}
