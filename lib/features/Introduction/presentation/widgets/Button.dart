import 'package:bakeandcake/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  final bool isActive;
  final String buttonText;
  final VoidCallback onTap;

  const Button({
    super.key,
    required this.isActive,
    required this.buttonText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 222,
        height: 45,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isActive ? AppTheme.primaryColor : theme.cardColor,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isActive ? Colors.transparent : theme.dividerColor,
          ),
        ),
        child: Text(
          buttonText,
          style: TextStyle(
            color: isActive ? Colors.white : theme.textTheme.bodyLarge?.color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
