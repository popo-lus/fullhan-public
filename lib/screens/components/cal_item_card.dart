import 'package:flutter/material.dart';
import 'package:fullhan/models/class/app_entity.dart';

class CalItemCard extends StatelessWidget {
  const CalItemCard({
    required this.isKoanCal,
    required this.itemIcon,
    required this.itemSummary,
    required this.itemDate,
    this.classStatus,
    this.itemLocation,
    this.itemDescription,
    super.key,
  });

  final bool isKoanCal;
  final IconData itemIcon;
  final String itemSummary;
  final String itemDate;
  final ClassStatus? classStatus;
  final String? itemLocation;
  final String? itemDescription;

  @override
  Widget build(BuildContext context) {
    final cardColor = (classStatus != null && classStatus != ClassStatus.none)
        ? Theme.of(context).colorScheme.tertiaryContainer
        : Theme.of(context).colorScheme.primaryContainer;
    final onCardColor = (classStatus != null && classStatus != ClassStatus.none)
        ? Theme.of(context).colorScheme.onTertiaryContainer
        : Theme.of(context).colorScheme.onPrimaryContainer;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 3,
      ),
      child: Card(
        color: cardColor,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Icon(
                  itemIcon,
                  size: 40,
                  color: onCardColor,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date (for KoanPage)
                    if (isKoanCal)
                      RichText(
                        text: TextSpan(
                          text: itemDate,
                          style: TextStyle(
                            fontSize: 14,
                            color: onCardColor,
                            fontFamily: 'M PLUS 1p',
                          ),
                        ),
                      ),

                    // Summary
                    Text(
                      itemSummary,
                      style: TextStyle(
                        fontSize: 22.5,
                        color: onCardColor,
                      ),
                    ),

                    if (!isKoanCal &&
                        itemDescription != null &&
                        itemDescription!.isNotEmpty)
                      Text(
                        itemDescription!,
                        style: TextStyle(
                          fontSize: 15,
                          color: onCardColor,
                        ),
                      ),

                    const SizedBox(height: 2),

                    // Status (for KoanPage)
                    if (isKoanCal)
                      if (classStatus != ClassStatus.none)
                        RichText(
                          text: TextSpan(
                            children: [
                              WidgetSpan(
                                child: Icon(
                                  Icons.priority_high_outlined,
                                  size: 18,
                                  color: onCardColor,
                                ),
                              ),
                              const WidgetSpan(child: SizedBox(width: 2)),
                              TextSpan(
                                text: classStatus!.japaneseName,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: onCardColor,
                                  fontFamily: 'M PLUS 1p',
                                ),
                              ),
                            ],
                          ),
                        ),

                    // Date (for ClePage)
                    if (!isKoanCal)
                      RichText(
                        text: TextSpan(
                          children: [
                            WidgetSpan(
                              child: Icon(
                                Icons.schedule_outlined,
                                size: 18,
                                color: onCardColor,
                              ),
                            ),
                            const WidgetSpan(child: SizedBox(width: 2)),
                            TextSpan(
                              text: itemDate,
                              style: TextStyle(
                                fontSize: 16,
                                color: onCardColor,
                                fontFamily: 'M PLUS 1p',
                              ),
                            ),
                          ],
                        ),
                      ),

                    // Location (for KoanPage)
                    if (isKoanCal)
                      RichText(
                        text: TextSpan(
                          children: [
                            WidgetSpan(
                              child: Icon(
                                Icons.location_on_outlined,
                                size: 18,
                                color: onCardColor,
                              ),
                            ),
                            const WidgetSpan(child: SizedBox(width: 2)),
                            TextSpan(
                              text: (itemLocation != '')
                                  ? itemLocation
                                  : 'Unknown',
                              style: TextStyle(
                                fontSize: 15,
                                color: onCardColor,
                                fontFamily: 'M PLUS 1p',
                              ),
                            ),
                          ],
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
}
