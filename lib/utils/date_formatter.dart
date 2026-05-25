import 'package:intl/intl.dart';

class DateFormatter {
  static String md(DateTime date) => DateFormat('M/d').format(date);

  static String mMdd(DateTime date) => DateFormat('MM/dd').format(date);

  static String hHmmss(DateTime date) => DateFormat('HH:mm:ss').format(date);

  static String hHmm(DateTime date) => DateFormat('HH:mm').format(date);

  static String mMddHHmmss(DateTime date) =>
      DateFormat('MM/dd HH:mm:ss').format(date);

  static List<String> get weekdayNames => ['月', '火', '水', '木', '金', '土', '日'];
}
