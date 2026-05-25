import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:fullhan/router/router.dart';
import 'package:fullhan/screens/components/primary_appbar.dart';
import 'package:fullhan/screens/components/primary_drawer/primary_drawer.dart';
import 'package:fullhan/utils/url_collection.dart';
import 'package:url_launcher/url_launcher.dart';

@RoutePage()
class RootPage extends StatelessWidget {
  const RootPage({super.key});

  Future<void> _launchUrl(Uri url) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> appBarActionButtonList = [
      IconButton(
        onPressed: () async {
          await _launchUrl(Uri.parse(UrlCollection.koanTopUrl));
        },
        icon: const Icon(Icons.language_outlined),
      ),
      IconButton(
        onPressed: () async {
          await context.router.pushPath('/settings');
        },
        icon: const Icon(Icons.settings_outlined),
      ),
      IconButton(
        onPressed: () async {
          await _launchUrl(Uri.parse(UrlCollection.cleTopUrl));
        },
        icon: const Icon(Icons.language_outlined),
      ),
    ];

    return AutoTabsRouter(
      routes: const [
        ClassRoute(),
        HomeRoute(),
        AssignmentRoute(),
      ],
      transitionBuilder: (context, child, animation) => FadeTransition(
        opacity: animation,
        child: child,
      ),
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        return Scaffold(
          appBar: PrimaryAppBar(
            actionButton: appBarActionButtonList[tabsRouter.activeIndex],
          ),
          drawer: const PrimaryDrawer(),
          body: child,
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: tabsRouter.activeIndex,
            onTap: tabsRouter.setActiveIndex,
            selectedFontSize: 12,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.table_chart_outlined),
                activeIcon: Icon(Icons.table_chart),
                label: '時間割',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.cottage_outlined),
                activeIcon: Icon(Icons.cottage_rounded),
                label: 'ホーム',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.assignment_outlined),
                activeIcon: Icon(Icons.assignment),
                label: '課題',
              ),
            ],
          ),
        );
      },
    );
  }
}
