import 'package:axelcorbera_techtest/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

// Botón personalizado con estilo consistente para toda la aplicación.
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isPrimary;
  final double width;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
    this.width = 328,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width,
        height: 58,
        decoration: BoxDecoration(
          color: isPrimary
              ? Theme.of(context).buttonTheme.colorScheme!.primary
              : AppColors.shimmerBase,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: isPrimary ? Colors.white : AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ),
  );
}
}
