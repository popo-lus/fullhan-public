import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fullhan/utils/svg_color_mapper.dart';
import 'package:fullhan/utils/url_collection.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

@RoutePage()
class WelcomePage extends ConsumerWidget {
  const WelcomePage({super.key});

  Future<void> _launchUrl(Uri url) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
        body: Column(
          children: [
            Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.6,
              color: Theme.of(context).colorScheme.primary,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture(
                    SvgAssetLoader(
                      'assets/images/FullHan_icon_with_title_v01.svg',
                      colorMapper: SvgColorMapper(
                        fromcolor: const Color(0xff364c97),
                        toColor: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                    height: 88,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'フル単を取りたい阪大生のための',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                  Text(
                    '時間割・課題確認アプリ',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () async =>
                  AutoRouter.of(context).pushPath('/welcomekoan'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                shape: const StadiumBorder(),
                fixedSize: Size(MediaQuery.of(context).size.width * 0.8, 50),
              ),
              child: Text(
                'はじめる',
                style: TextStyle(
                  fontSize: 20,
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 16,
                horizontal: 64,
              ),
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'はじめるを押すと、アプリの',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontSize: 12,
                        fontFamily: 'M PLUS 1p',
                      ),
                    ),
                    TextSpan(
                      text: '利用規約',
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontSize: 12,
                        fontFamily: 'M PLUS 1p',
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () async => _launchUrl(
                              Uri.parse(UrlCollection.termsOfServiceUrl),
                            ),
                    ),
                    TextSpan(
                      text: '、',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontSize: 12,
                        fontFamily: 'M PLUS 1p',
                      ),
                    ),
                    TextSpan(
                      text: 'プライバシーポリシー',
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontSize: 12,
                        fontFamily: 'M PLUS 1p',
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () async => _launchUrl(
                              Uri.parse(UrlCollection.privacyPolicyUrl),
                            ),
                    ),
                    TextSpan(
                      text: 'に同意したことになります。',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontSize: 12,
                        fontFamily: 'M PLUS 1p',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 64),
          ],
        ),
      );
}
