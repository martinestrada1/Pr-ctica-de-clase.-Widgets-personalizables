import 'package:flutter/material.dart';
import '../atoms/custom_text.dart';

// MOLÉCULA: Botón con icono y texto (ej. acción en recetas)
class ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color buttonColor;
  final VoidCallback onPressed;

  const ActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.buttonColor = Colors.red,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: CustomText(
        text: label,
        color: Colors.white,
        isBold: true,
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }
}
