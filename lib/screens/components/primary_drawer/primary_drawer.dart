import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fullhan/screens/components/primary_drawer/primary_drawer_listtile.dart';
import 'package:fullhan/screens/dev/dev.dart';
import 'package:fullhan/utils/svg_color_mapper.dart';
import 'package:fullhan/utils/url_collection.dart';
import 'package:url_launcher/url_launcher.dart';

class PrimaryDrawer extends StatelessWidget implements PreferredSizeWidget {
  const PrimaryDrawer({
    super.key,
    this.title,
  });

  final String? title;

  Future<void> _launchUrl(Uri url) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) => Drawer(
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 8,
                        bottom: 16,
                        left: 16,
                        right: 16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SvgPicture(
                            SvgAssetLoader(
                              'assets/images/FullHan_icon_with_title_v01.svg',
                              colorMapper: SvgColorMapper(
                                fromcolor: const Color(0xff364c97),
                                toColor: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                            height: 48,
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'フル単を取りたい阪大生のための\n時間割・課題確認アプリ',
                          ),
                        ],
                      ),
                    ),
                    const Divider(),
                    PrimaryDrawerListtile(
                      text: 'KOANを開く',
                      icon: const Icon(Icons.language_outlined),
                      onTap: () async =>
                          _launchUrl(Uri.parse(UrlCollection.koanTopUrl)),
                    ),
                    PrimaryDrawerListtile(
                      text: 'CLEを開く',
                      icon: const Icon(Icons.language_outlined),
                      onTap: () async =>
                          _launchUrl(Uri.parse(UrlCollection.cleTopUrl)),
                    ),
                    const Divider(
                      indent: 62.5,
                    ),
                    PrimaryDrawerListtile(
                      text: '設定',
                      icon: const Icon(Icons.settings_outlined),
                      onTap: () async =>
                          AutoRouter.of(context).pushPath('/settings'),
                    ),
                    PrimaryDrawerListtile(
                      text: 'フィードバックを送信',
                      icon: const Icon(Icons.message_outlined),
                      onTap: () async => _launchUrl(
                        Uri.parse(UrlCollection.feedbackSendUrl),
                      ),
                    ),
                    if (kDebugMode)
                      PrimaryDrawerListtile(
                        text: 'DevPage',
                        icon: const Icon(Icons.flutter_dash_outlined),
                        onTap: () async => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const DevPage(),
                          ),
                        ),
                      ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(top: 16, bottom: 8),
                      child: GestureDetector(
                        onTap: () async => _launchUrl(
                          Uri.parse(UrlCollection.pochipochiXUrl),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: Image.asset(
                                'assets/images/potipoti_icon.png',
                                width: 48,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Column(
                              children: [
                                Text('Supported by\nぽちぽちのつどい'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
