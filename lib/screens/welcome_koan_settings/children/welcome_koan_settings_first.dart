import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

PageViewModel welcomeKoanSettingsFirstPage() => PageViewModel(
      title: '時間割機能',
      bodyWidget: const Column(
        children: [
          Text('KOANに登録された履修情報をもとに'),
          Text('時間割を自動生成します'),
          Text('一度設定すれば、卒業まで再設定の必要はありません'),
          SizedBox(height: 16),
          Text('KOANと連携するために'),
          Text('次の手順に従ってください'),
        ],
      ),
      image: Image.asset(
        'assets/images/introduction/koan_0.png',
      ),
      decoration: const PageDecoration(
        bodyFlex: 6,
        imageFlex: 6,
        safeArea: 80,
      ),
    );
