import 'package:flutter/material.dart';

// ÁTOMO: Texto reutilizable con estilos personalizados
class CustomText extends StatelessWidget {
  final String text;
  final Color color;
  final bool isBold;
  final double fontSize;

  const CustomText({
    super.key,
    required this.text,
    this.color = Colors.black,
    this.isBold = false,
    this.fontSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
        fontSize: fontSize,
      ),
    );
  }
}
