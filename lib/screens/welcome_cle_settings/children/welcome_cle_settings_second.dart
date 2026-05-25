import 'package:carousel_slider/carousel_slider.dart';
import 'package:community_material_icon/community_material_icon.dart';
import 'package:flutter/material.dart';
import 'package:fullhan/screens/components/web_view.dart';
import 'package:fullhan/utils/url_collection.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:webview_flutter/webview_flutter.dart';

PageViewModel welcomeCleSettingsSecondPage(BuildContext context) =>
    PageViewModel(
      title: 'CLEと連携',
      bodyWidget: const Column(
        spacing: 4,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(CommunityMaterialIcons.numeric_1_circle_outline),
              SizedBox(width: 8),
              Text('下のボタンよりCLEにログイン'),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(CommunityMaterialIcons.numeric_2_circle_outline),
              SizedBox(width: 8),
              Text('右上の⋯を押し\n「カレンダーを共有」をクリック'),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(CommunityMaterialIcons.numeric_3_circle_outline),
              SizedBox(width: 8),
              Text('URLの横に表示されたコピーボタンをクリック'),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(CommunityMaterialIcons.numeric_4_circle_outline),
              SizedBox(width: 8),
              Text('右下の完了ボタンを押し、URLを貼り付け'),
            ],
          ),
        ],
      ),
      image: CarouselSlider(
        options: CarouselOptions(autoPlay: true),
        items: [
          Image.asset(
            'assets/images/introduction/cle_1.png',
            fit: BoxFit.cover,
          ),
          Image.asset(
            'assets/images/introduction/cle_2.png',
            fit: BoxFit.cover,
          ),
          Image.asset(
            'assets/images/introduction/cle_3.png',
            fit: BoxFit.cover,
          ),
          Image.asset(
            'assets/images/introduction/cle_4.png',
            fit: BoxFit.cover,
          ),
        ],
      ),
      footer: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.primary,
          ),
          child: Text(
            'CLEから連携用URLを取得',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
          onPressed: () async {
            final controller = WebViewController();
            await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
            await controller.setNavigationDelegate(
              NavigationDelegate(
                onPageFinished: (url) async {
                  if (url == UrlCollection.cleAfterLoginUrl ||
                      url == UrlCollection.cleAfterLoginUrl2) {
                    await controller.loadRequest(
                      Uri.parse(UrlCollection.cleGetCalUrl),
                    );
                  }
                },
              ),
            );
            await controller.loadRequest(Uri.parse(UrlCollection.cleGetCalUrl));

            if (!context.mounted) {
              return;
            }
            return showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              enableDrag: false,
              builder: (_) => FractionallySizedBox(
                heightFactor: 0.8,
                child: WebView(controller: controller),
              ),
            );
          },
        ),
      ),
      decoration: const PageDecoration(
        bodyFlex: 6,
        imageFlex: 6,
        safeArea: 80,
      ),
    );
