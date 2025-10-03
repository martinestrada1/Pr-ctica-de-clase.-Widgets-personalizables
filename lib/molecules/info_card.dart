import 'package:flutter/material.dart';
import '../atoms/custom_text.dart';

// MOLÉCULA: Tarjeta informativa para una receta
class InfoCard extends StatelessWidget {
  final String recipeName;
  final String description;
  final Color cardColor;

  const InfoCard({
    super.key,
    required this.recipeName,
    required this.description,
    this.cardColor = Colors.orange,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: recipeName,
              color: cardColor,
              isBold: true,
              fontSize: 20,
            ),
            const SizedBox(height: 6),
            CustomText(
              text: description,
              color: Colors.grey[800]!,
              fontSize: 14,
            ),
          ],
        ),
      ),
    );
  }
}
