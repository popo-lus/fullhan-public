import 'package:flutter/material.dart';
import 'package:fullhan/utils/url_collection.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePotipotiAdCard extends StatelessWidget {
  const HomePotipotiAdCard({super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: GestureDetector(
                    onTap: () async {
                      final url = Uri.parse(UrlCollection.pochipochiXUrl);
                      if (!await launchUrl(url)) {
                        throw Exception('Could not launch $url');
                      }
                    },
                    child: Image.asset(
                      'assets/images/potipoti_icon.png',
                      width: 64,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'このアプリは、',
                        style: TextStyle(
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        'アプリ開発サークル「ぽちぽちのつどい」',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'のメンバーによって開発されています。\nアプリ開発に興味がある方は、ぜひ左のアイコンをタップしてご連絡ください！',
                        style: TextStyle(
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
