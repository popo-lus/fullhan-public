import 'package:flutter/material.dart';
import 'package:fullhan/screens/home/components/home_list_card_button.dart';
import 'package:fullhan/utils/url_collection.dart';

class HomeUrlCard extends StatelessWidget {
  const HomeUrlCard({super.key});

  @override
  Widget build(BuildContext context) => const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 3),
        child: Card(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 32, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                HomeListCardButton(
                  text: 'マイハンダイ',
                  icon: Icons.home_outlined,
                  url: UrlCollection.myHandaiTopUrl,
                ),
                HomeListCardButton(
                  text: 'OUMail',
                  icon: Icons.mail_outline_rounded,
                  url: UrlCollection.ouMailTopUrl,
                ),
                HomeListCardButton(
                  text: 'KOAN',
                  icon: Icons.school_outlined,
                  url: UrlCollection.koanTopUrl,
                ),
                HomeListCardButton(
                  text: 'CLE',
                  icon: Icons.assignment_outlined,
                  url: UrlCollection.cleTopUrl,
                ),
              ],
            ),
          ),
        ),
      );
}
