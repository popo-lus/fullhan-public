import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

PageViewModel welcomeCleSettingsFirstPage() => PageViewModel(
      title: '課題表示機能',
      bodyWidget: const Column(
        children: [
          Text('CLEに登録された課題情報を一覧表示します'),
          Text('提出期限が近い課題を通知することもできます'),
          Text('一度設定すれば、卒業まで再設定の必要はありません'),
          SizedBox(height: 16),
          Text('CLEと連携するために'),
          Text('次の手順に従ってください'),
        ],
      ),
      image: Image.asset(
        'assets/images/introduction/cle_0.png',
      ),
      decoration: const PageDecoration(
        bodyFlex: 6,
        imageFlex: 6,
        safeArea: 80,
      ),
    );
