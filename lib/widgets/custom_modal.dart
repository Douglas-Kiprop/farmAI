import 'package:flutter/material.dart';
import 'package:fairm_app/theme/app_theme.dart';

class CustomModal extends StatelessWidget {
  final String title;
  final Widget content;
  final List<Widget>? actions;

  const CustomModal({
    super.key,
    required this.title,
    required this.content,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.spacing.medium), // Rounded corners
      ),
      titlePadding: EdgeInsets.all(AppTheme.spacing.medium),
      contentPadding: EdgeInsets.symmetric(horizontal: AppTheme.spacing.medium),
      actionsPadding: EdgeInsets.all(AppTheme.spacing.medium),
      title: Text(
        title,
        style: theme.textTheme.headlineSmall?.copyWith(
          color: AppTheme.textPrimaryColor,
        ),
      ),
      content: SingleChildScrollView(
        child: content,
      ),
      actions: actions,
    );
  }

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required Widget content,
    List<Widget>? actions,
  }) {
    return showDialog<T>(
      context: context,
      builder: (BuildContext context) {
        return CustomModal(
          title: title,
          content: content,
          actions: actions,
        );
      },
    );
  }
}