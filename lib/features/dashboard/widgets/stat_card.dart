import 'package:flutter/material.dart';
import 'package:mvvm_arc/core/constants/app_sizes.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(padding: EdgeInsets.all(AppSizes.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(AppSizes.sm),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppSizes.radiusMedium)
            ),
            child: Icon(icon, color: theme.colorScheme.onPrimaryContainer),
          ),
          SizedBox(height: AppSizes.md,),
          Text(title, style: theme.textTheme.bodyMedium,),
          SizedBox(height: AppSizes.xs,),
          Text(value, style: theme.textTheme.titleLarge,)
        ],
      ),
      
      ),
    );
  }
}
