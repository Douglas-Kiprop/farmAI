import 'package:flutter/material.dart';
import 'package:fairm_app/theme/app_theme.dart';

class CustomProgressBar extends StatelessWidget {
  final double value; // Value between 0.0 and 1.0
  final double? height;
  final Color? backgroundColor;
  final Color? valueColor;

  const CustomProgressBar({
    super.key,
    required this.value,
    this.height = 8.0,
    this.backgroundColor,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppTheme.spacing.small), // Rounded corners
      child: LinearProgressIndicator(
        value: value,
        minHeight: height,
        backgroundColor: backgroundColor ?? AppTheme.surfaceColor,
        valueColor: AlwaysStoppedAnimation<Color>(valueColor ?? AppTheme.primaryColor),
      ),
    );
  }
}