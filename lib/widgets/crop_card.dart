import 'package:flutter/material.dart';
import 'package:fairm_app/theme/app_theme.dart';

class CropCard extends StatelessWidget {
  final String cropName;
  final String cropStatus;
  final String imageUrl;
  final VoidCallback? onTap;

  const CropCard({
    super.key,
    required this.cropName,
    required this.cropStatus,
    required this.imageUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: theme.cardTheme.elevation,
      shape: theme.cardTheme.shape,
      margin: EdgeInsets.all(AppTheme.spacing.small), // Using small margin from AppTheme
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTheme.lightTheme.cardTheme.shape?.borderRadius as BorderRadiusGeometry),
        child: Padding(
          padding: EdgeInsets.all(AppTheme.spacing.medium), // Using medium padding from AppTheme
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Placeholder for crop image
              ClipRRect(
                borderRadius: BorderRadius.circular(AppTheme.spacing.small),
                child: Image.network(
                  imageUrl,
                  height: 100,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 100,
                    width: double.infinity,
                    color: AppTheme.backgroundColor,
                    child: Icon(Icons.image, color: AppTheme.textSecondaryColor),
                  ),
                ),
              ),
              SizedBox(height: AppTheme.spacing.small),
              Text(
                cropName,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.textPrimaryColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: AppTheme.spacing.extraSmall),
              Text(
                cropStatus,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondaryColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}