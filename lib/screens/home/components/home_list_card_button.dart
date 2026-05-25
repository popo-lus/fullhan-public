import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeListCardButton extends StatelessWidget {
  const HomeListCardButton({
    required this.text,
    required this.icon,
    required this.url,
    super.key,
  });

  final String text;
  final IconData icon;
  final String url;

  Future<void> _launchUrl(Uri url) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () async => _launchUrl(Uri.parse(url)),
        child: SizedBox(
          width: 64,
          child: Column(
            children: [
              Icon(icon, size: 24),
              Text(text, style: const TextStyle(fontSize: 10)),
            ],
          ),
        ),
      );
}
