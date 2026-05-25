import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fullhan/utils/svg_color_mapper.dart';
import 'package:introduction_screen/introduction_screen.dart';

PageViewModel welcomeCompleteSecondPage(BuildContext context) => PageViewModel(
      title: 'ようこそ！',
      bodyWidget: const Column(
        spacing: 4,
        children: [
          Text('全ての設定が完了しました'),
          Text('フル阪と一緒に、フル単を目指しましょう！'),
        ],
      ),
      image: SvgPicture(
        SvgAssetLoader(
          'assets/images/FullHan_icon_with_title_v01.svg',
          colorMapper: SvgColorMapper(
            fromcolor: const Color(0xff364c97),
            toColor: Theme.of(context).colorScheme.primary,
          ),
        ),
        height: 88,
      ),
      decoration: const PageDecoration(
        bodyFlex: 6,
        imageFlex: 6,
        safeArea: 80,
      ),
    );
