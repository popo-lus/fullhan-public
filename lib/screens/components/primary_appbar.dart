import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fullhan/utils/svg_color_mapper.dart';

class PrimaryAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PrimaryAppBar({
    required this.actionButton,
    super.key,
  });

  final Widget actionButton;

  @override
  Widget build(BuildContext context) => AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        scrolledUnderElevation: 0,
        title: SvgPicture(
          SvgAssetLoader(
            'assets/images/FullHan_icon_v01.svg',
            colorMapper: SvgColorMapper(
              fromcolor: const Color(0xff364c97),
              toColor: Theme.of(context).colorScheme.primary,
            ),
          ),
          width: 44,
          height: 44,
        ),
        actions: [actionButton],
        centerTitle: true,
      );

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
