import 'dart:ui';

import 'package:flutter_svg/svg.dart';

class SvgColorMapper implements ColorMapper {
  const SvgColorMapper({
    required this.fromcolor,
    required this.toColor,
  });

  final Color fromcolor;
  final Color toColor;

  @override
  Color substitute(
    String? id,
    String elementName,
    String attributeName,
    Color color,
  ) {
    if (color == fromcolor) {
      return toColor;
    }
    return color;
  }
}
