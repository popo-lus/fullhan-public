import 'package:flutter/material.dart';

class ClassCard extends StatelessWidget {
  const ClassCard({
    required this.summary,
    required this.cardColor,
    required this.textColor,
    super.key,
  });

  final String summary;
  final Color cardColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) => Card(
        color: cardColor,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  summary,
                  textScaler: const TextScaler.linear(0.9),
                  style: TextStyle(
                    color: textColor,
                  ),
                  overflow: TextOverflow.fade,
                ),
              ),
            ],
          ),
        ),
      );
}
