import 'package:flutter/material.dart';
import 'package:fairm_app/theme/app_theme.dart';

class CustomChip extends StatelessWidget {
  final String label;
  final Color? backgroundColor;
  final Color? textColor;
  final VoidCallback? onTap;

  const CustomChip({
    super.key,
    required this.label,
    this.backgroundColor,
    this.textColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Chip(
        label: Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: textColor ?? AppTheme.surfaceColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: backgroundColor ?? AppTheme.primaryColor,
        padding: EdgeInsets.symmetric(
          horizontal: AppTheme.spacing.small,
          vertical: AppTheme.spacing.extraSmall,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.spacing.medium), // More rounded corners
        ),
      ),
    );
  }
}