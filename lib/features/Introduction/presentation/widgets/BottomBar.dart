import 'package:bakeandcake/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class BottomBar extends StatelessWidget {
  final bool isActive;
  const BottomBar({super.key, required this.isActive});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      height: 4,
      decoration: BoxDecoration(
        color: isActive
            ? AppTheme.primaryColor
            : theme.dividerColor,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
